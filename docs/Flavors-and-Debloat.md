# Flavors & Debloat

Jimdroid is built for running Android apps cleanly on Linux—not for carrying around every stock phone app ever shipped. UAS separates **what app store layer you want** (`flavors/`) from **what stock bloat gets removed** (`profiles/`).

## Flavors

| Flavor | F-Droid + Privileged Ext | microG | GApps Hooks | Redistributable? |
|--------|--------------------------|--------|-------------|------------------|
| `vanilla-foss` *(default)* | Yes | No | No | Yes |
| `microg` | Yes | Yes | No | Yes |
| `gapps-ready` | No | No | Yes (hooks only) | No (user supplies GApps) |

- **`vanilla-foss`:** Best choice for pure FOSS workflows, older Android nostalgia, and developers who sideload APKs over ADB.
- **`microg`:** Adds compatibility services (`GmsCore`, `GsfProxy`, `FakeStore`) for apps that expect basic Google APIs (requires signature spoofing in the Android tree).
- **`gapps-ready`:** Prepares permissions and hooks only. UAS **never** bundles proprietary Google Apps binaries.

## Debloat Profile (`minimal-core`)

The default profile lives in `profiles/minimal-core.conf` and `profiles/exclude-bloat.list`.

**What stays (stability first):**
- Graphics, audio, input, camera, Wi-Fi/Ethernet, Binder/Minder
- `adbd` ready on localhost port `5505`
- `Settings`, `SettingsProvider`, `SystemUI`
- `PackageInstaller`, `DocumentsUI`, `ExternalStorageProvider`, `MediaProvider`, `DownloadProvider`
- `LatinIME` keyboard and WebView

**What gets trimmed by default:**
- Setup wizards (`SetupWizard`, `Provision`)
- Cellular telephony, dialer, SMS, carrier config, and SIM toolkit apps (the `phone` target marks `KEEP_OPTIONAL_GROUPS=telephony` if you want them back)
- NFC, Secure Element, FM radio
- Print spoolers, dream screensavers, easter eggs, live wallpapers, and stock email/music/calendar apps
- Heavy upstream graphics trees replaced by container-friendly forks (`libdrm`, `mesa3d`, `minigbm`, Intel `libva`)

Need to keep a trimmed package? Simply comment out or delete its line in `profiles/exclude-bloat.list` before running `uas-build --step system`.
