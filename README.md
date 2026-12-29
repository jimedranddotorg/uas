# Universal Android Subsystem (UAS)

`jimedranddotorg/uas` builds universal Android images for **Jimdroid** from **API 20 (Android 4.4 KitKat)** through **API 36+**, across `arm`, `arm64`, `x86`, and `x86_64`.

## Highlights
- **Build-time feature matrix:** `Android.mk` (API 20–27) + Soong `Android.bp` (API 28+).
- **HAL generations:** Legacy HAL1 (API 20–25), Treble HIDL (API 26–30), and AIDL (API 31+).
- **Flavors:** `vanilla-foss` (default, F-Droid + F-Droid Privileged Extension), `microg`, and `gapps-ready`.
- **Form factors:** PC (primary: LineageOS / AOSP-Googlebook), Phone/foldable, Tablet, TV, Automotive, Wear (`600x600`), and XR (`1280x720`).
- **Output bundle:** `system.img` + `vendor.img` + `jimdroid-image.toml`.
- **Versioning:** `api<N>-yymmdd-<6commitcode>`.

## License

Dual-friendly Apache-2.0 / GPL-2.0-or-later for compatibility with AOSP/LineageOS trees.
