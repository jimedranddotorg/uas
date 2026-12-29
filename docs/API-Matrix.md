# API Matrix (API 20–37+)

UAS keeps a clean folder for each Android API generation so legacy FOSS apps and modern Android 14–16 apps can both live under one roof.

## Why Both `Android.mk` and `Android.bp`?

Android changed its build system over time:

- **API 20–27 (Android 4.4 to 8.1):** Uses GNU Make (`Android.mk`).
- **API 29+ (Android 10 to 17):** Uses Soong (`Android.bp`).

Keeping both formats means we don't try to force modern Soong syntax onto KitKat or Nougat, and we don't force legacy Make rules onto Android 14+.

## Tier Overview

| API | Android | Codename | HAL Gen | Multilib | Upstream Base | Est. One-By-One | Est. Full Tree |
|-----|---------|----------|---------|----------|---------------|-----------------|----------------|
| 20 | 4.4W | KitKat | HAL1 | 32 | `custom-aosp-4.4` | ~22 GiB | ~90 GiB |
| 25 | 7.1.2 | Nougat | HAL1 | 32+64 | `lineage-14.1` | ~25 GiB | ~110 GiB |
| 27 | 8.1 | Oreo | HIDL (early) | 32+64 | `lineage-15.1` | ~28 GiB | ~120 GiB |
| 29 | 10 | Q | HIDL | 32+64 | `lineage-17.1` | ~32 GiB | ~130 GiB |
| 30 | 11 | R | HIDL (early AIDL) | 32+64 | `lineage-18.1` | ~35 GiB | ~140 GiB |
| 33 | 13 | Tiramisu | AIDL | 32+64 | `lineage-20.0` | ~40 GiB | ~150 GiB |
| 34 | 14 | UpsideDownCake | AIDL | 32+64 | `lineage-21.0` | ~42 GiB | ~160 GiB |
| 35 | 15 | VanillaIceCream | AIDL | 64 | `lineage-22.0` | ~45 GiB | ~175 GiB |
| 36 | 16 | Baklava | AIDL | 64 | `lineage-23.0-dev` | ~48 GiB | ~185 GiB |
| 37 | 17 | CinnamonBun | AIDL | 64 | `aosp-android17-dev` | ~50 GiB | ~195 GiB |

## Which Tier Should I Pick?

- **Best default for Jimdroid:** `api-34` (Android 14) or `api-33` (Android 13, matches Waydroid LineageOS 20 and `waydroid-nvidia`).
- **Lighter nostalgic / FOSS testing:** `api-25` (Nougat) or `api-20` (KitKat). Note that legacy tiers need extra care around 32-bit binder ioctls and older WebView/TLS roots.
- **Testing the latest apps:** `api-35` (Android 15), `api-36` (Android 16), or `api-37` (Android 17), all 64-bit-first.

Every tier's exact machine-readable settings live in `api-<N>/compat.conf`.
