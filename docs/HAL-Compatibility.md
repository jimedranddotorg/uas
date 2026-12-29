# HAL Compatibility

A **HAL** (Hardware Abstraction Layer) is the small bridge between Android and the Linux host hardware. UAS organizes HAL specs under `hal/` so each subsystem stays clear across HAL1, HIDL, and AIDL generations.

All module names below were verified against `android_hardware_waydroid` and `android_vendor_waydroid`.

## Graphics (`hal/graphics/`)

- **Modules:** `gralloc.gbm`, `hwcomposer.waydroid`
- **HIDL service:** `android.hardware.graphics.composer@2.1-service`
- **Wayland extensions:** `vendor.waydroid.display@1.0..1.2`, `vendor.waydroid.window@1.0..1.2`, `vendor.waydroid.task@1.0`, `vendor.waydroid.clipboard@1.0`
- **Window naming:** Preserves `TID:<task>#...` layer tags so multi-window desktops can separate each Android app into its own host window.
- **Host backends:** Mesa GBM, VirGL, Venus, NVIDIA modes (`nvidia-prolapse`, `glibc-shim`), and SwiftShader software fallback.

## Audio (`hal/audio/`)

- **Legacy module (API 20–25):** `audio.primary.waydroid`
- **HIDL service (API 26–30):** `android.hardware.audio@2.0-service`
- **AIDL service (API 31+):** `android.hardware.audio.service`
- **Host backends:** PipeWire (default) with PulseAudio fallback and null-sink fallback in headless mode.

## Camera (`hal/camera/`)

- **HIDL service:** `android.hardware.camera.provider@2.4-service`
- **AIDL interface:** `android.hardware.camera.provider.ICameraProvider`
- **Host backends:** V4L2 and PipeWire cameras, plus a virtual camera fallback when no webcam is attached.

## Wi-Fi & Network (`hal/wifi/`)

- **Default:** Ethernet over Jimdroid's `jimdroid0` bridge (`192.168.240.0/24`) with built-in DNS/DHCP.
- **Optional Wi-Fi:** `mac80211_hwsim` virtual radio or borrowing a host WLAN PHY when supported.

## Binder / Minder (`hal/binder/`)

- Supports **Minder** (`/dev/minder`), kernel **`binderfs`**, and legacy `/dev/binder*`.
- See [Binder & Minder](Binder-and-Minder.md) for details.

## Optional TV & Automotive HALs (`waydroid-atv` Reference)

Grounded in `waydroid-atv/android_hardware_interfaces` and staged only when the matching target is chosen (so `pc` stays lean):

- **TV (`hal/tv/`, `--target tv`):** `android.hardware.tv.hdmi.{cec,connection,earc}`, `android.hardware.tv.input`, `android.hardware.tv.mediaquality`, `android.hardware.tv.tuner` (plus HIDL `tv.cec@1.0..1.1` and `tv.input@1.0`).
- **Automotive (`hal/automotive/`, `--target automotive`):** `android.hardware.automotive.{audiocontrol,can,evs,ivn,occupant_awareness,remoteaccess,vehicle}` (plus HIDL `vehicle@2.0`).

## Shared Vendor Overlay (`hal/vendor-overlay/`)

During `uas-build --step vendor`, UAS stages five small, clean-room template files:

- `hosthals.xml` — HIDL host passthrough allowlist
- `hostaidls.conf` — AIDL host passthrough allowlist
- `file_contexts` — extra root folders (`/odm_extra`, `/vendor_extra`, `/mnt_extra`, `/run`, `/var`, `/tmp`)
- `uas.prop` — sets `ro.setupwizard.mode=DISABLED`, `debug.sf.treat_170m_as_sRGB=1` (SurfaceFlinger parses this as an integer), and `service.adb.tcp.port=5505`
- `pc.xml` — enables `android.hardware.type.pc` when `--target pc` is selected
