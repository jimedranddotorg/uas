# UAS (Universal Android Subsystem) Skills (`skills.sh`)

This directory contains **112** dedicated AgentSkills formatted for [skills.sh](https://skills.sh) (`skills/<name>/SKILL.md`).

## Install

```bash
npx skills add jimedranddotorg/uas
```

## API Manifests (10)

| Skill | Description |
|-------|-------------|
| [uas-api-20-manifest](uas-api-20-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 20 (Android 4.4W KitKat). |
| [uas-api-25-manifest](uas-api-25-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 25 (Android 7.1.2 Nougat). |
| [uas-api-27-manifest](uas-api-27-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 27 (Android 8.1 Oreo). |
| [uas-api-29-manifest](uas-api-29-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 29 (Android 10 Q). |
| [uas-api-30-manifest](uas-api-30-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 30 (Android 11 R). |
| [uas-api-33-manifest](uas-api-33-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 33 (Android 13 Tiramisu). |
| [uas-api-34-manifest](uas-api-34-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 34 (Android 14 UpsideDownCake). |
| [uas-api-35-manifest](uas-api-35-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 35 (Android 15 VanillaIceCream). |
| [uas-api-36-manifest](uas-api-36-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 36 (Android 16 Baklava). |
| [uas-api-37-manifest](uas-api-37-manifest/SKILL.md) | Emit a validated jimdroid-image.toml manifest for API 37 (Android 17 CinnamonBun). |

## API Tiers (10)

| Skill | Description |
|-------|-------------|
| [uas-api-20](uas-api-20/SKILL.md) | Configure and stage UAS builds for API 20 (Android 4.4W KitKat, HAL1, custom-aosp-4.4). |
| [uas-api-25](uas-api-25/SKILL.md) | Configure and stage UAS builds for API 25 (Android 7.1.2 Nougat, HAL1, lineage-14.1). |
| [uas-api-27](uas-api-27/SKILL.md) | Configure and stage UAS builds for API 27 (Android 8.1 Oreo, HIDL, lineage-15.1). |
| [uas-api-29](uas-api-29/SKILL.md) | Configure and stage UAS builds for API 29 (Android 10 Q, HIDL, lineage-17.1). |
| [uas-api-30](uas-api-30/SKILL.md) | Configure and stage UAS builds for API 30 (Android 11 R, HIDL, lineage-18.1). |
| [uas-api-33](uas-api-33/SKILL.md) | Configure and stage UAS builds for API 33 (Android 13 Tiramisu, AIDL, lineage-20.0). |
| [uas-api-34](uas-api-34/SKILL.md) | Configure and stage UAS builds for API 34 (Android 14 UpsideDownCake, AIDL, lineage-21.0). |
| [uas-api-35](uas-api-35/SKILL.md) | Configure and stage UAS builds for API 35 (Android 15 VanillaIceCream, AIDL, lineage-22.0). |
| [uas-api-36](uas-api-36/SKILL.md) | Configure and stage UAS builds for API 36 (Android 16 Baklava, AIDL, lineage-23.0). |
| [uas-api-37](uas-api-37/SKILL.md) | Configure and stage UAS builds for API 37 (Android 17 CinnamonBun, AIDL, lineage-24.0). |

## Architectures (4)

| Skill | Description |
|-------|-------------|
| [uas-arch-arm](uas-arch-arm/SKILL.md) | Plan UAS builds for 32-bit ARM (arm) targets. |
| [uas-arch-arm64](uas-arch-arm64/SKILL.md) | Plan UAS builds for 64-bit ARM (arm64) targets. |
| [uas-arch-x86](uas-arch-x86/SKILL.md) | Plan UAS builds for 32-bit x86 targets. |
| [uas-arch-x86-64](uas-arch-x86-64/SKILL.md) | Plan UAS builds for 64-bit x86_64 targets (default). |

## Binder & Minder (1)

| Skill | Description |
|-------|-------------|
| [uas-binder-minder-modes](uas-binder-minder-modes/SKILL.md) | Maintain Binder, binderfs, and Minder mode guidance across API 20-37. |

## Documentation (5)

| Skill | Description |
|-------|-------------|
| [uas-doc-api-matrix](uas-doc-api-matrix/SKILL.md) | Maintain docs/API-Matrix.md alongside COMPATIBILITY.md. |
| [uas-doc-plan](uas-doc-plan/SKILL.md) | Maintain PLAN.md with honest completed vs pending milestones. |
| [uas-doc-quickstart](uas-doc-quickstart/SKILL.md) | Maintain the UAS Quickstart guide. |
| [uas-doc-troubleshooting](uas-doc-troubleshooting/SKILL.md) | Maintain UAS troubleshooting guidance for disk, repo, and image issues. |
| [uas-pages-workflow](uas-pages-workflow/SKILL.md) | Maintain the GitHub Pages Jekyll deployment workflow for UAS. |

## Flavors & Debloat (8)

| Skill | Description |
|-------|-------------|
| [uas-flavor-gapps-ready](uas-flavor-gapps-ready/SKILL.md) | Configure the `gapps-ready` UAS flavor: Hooks-only flavor for user-supplied GApps (no proprietary binaries bundled). |
| [uas-flavor-gapps-ready-stage](uas-flavor-gapps-ready-stage/SKILL.md) | Stage `gapps-ready` flavor metadata into a Jimdroid-compatible bundle. |
| [uas-flavor-microg](uas-flavor-microg/SKILL.md) | Configure the `microg` UAS flavor: FOSS core plus microG compatibility services (signature spoofing required). |
| [uas-flavor-microg-stage](uas-flavor-microg-stage/SKILL.md) | Stage `microg` flavor metadata into a Jimdroid-compatible bundle. |
| [uas-flavor-vanilla-foss](uas-flavor-vanilla-foss/SKILL.md) | Configure the `vanilla-foss` UAS flavor: Default 100% FOSS flavor with F-Droid and F-Droid Privileged Extension. |
| [uas-flavor-vanilla-foss-stage](uas-flavor-vanilla-foss-stage/SKILL.md) | Stage `vanilla-foss` flavor metadata into a Jimdroid-compatible bundle. |
| [uas-profile-exclude-bloat](uas-profile-exclude-bloat/SKILL.md) | Audit or update profiles/exclude-bloat.list to cut unused stock AOSP bloat. |
| [uas-profile-minimal-core](uas-profile-minimal-core/SKILL.md) | Tune the minimal-core profile keeping stability-first Android packages. |

## Form Factors (15)

| Skill | Description |
|-------|-------------|
| [uas-phone-telephony-optin](uas-phone-telephony-optin/SKILL.md) | Keep optional telephony packages when building the phone target. |
| [uas-target-automotive](uas-target-automotive/SKILL.md) | Configure the `automotive` form-factor preset (1280x720, 160 dpi). |
| [uas-target-automotive-bundle](uas-target-automotive-bundle/SKILL.md) | Generate a complete overlay bundle and manifest for the `automotive` target (1280x720). |
| [uas-target-pc](uas-target-pc/SKILL.md) | Configure the `pc` form-factor preset (1280x720, 160 dpi). |
| [uas-target-pc-bundle](uas-target-pc-bundle/SKILL.md) | Generate a complete overlay bundle and manifest for the `pc` target (1280x720). |
| [uas-target-phone](uas-target-phone/SKILL.md) | Configure the `phone` form-factor preset (480x800, 280 dpi). |
| [uas-target-phone-bundle](uas-target-phone-bundle/SKILL.md) | Generate a complete overlay bundle and manifest for the `phone` target (480x800). |
| [uas-target-tablet](uas-target-tablet/SKILL.md) | Configure the `tablet` form-factor preset (1280x800, 160 dpi). |
| [uas-target-tablet-bundle](uas-target-tablet-bundle/SKILL.md) | Generate a complete overlay bundle and manifest for the `tablet` target (1280x800). |
| [uas-target-tv](uas-target-tv/SKILL.md) | Configure the `tv` form-factor preset (1920x1080, 240 dpi). |
| [uas-target-tv-bundle](uas-target-tv-bundle/SKILL.md) | Generate a complete overlay bundle and manifest for the `tv` target (1920x1080). |
| [uas-target-wear](uas-target-wear/SKILL.md) | Configure the `wear` form-factor preset (600x600, 320 dpi). |
| [uas-target-wear-bundle](uas-target-wear-bundle/SKILL.md) | Generate a complete overlay bundle and manifest for the `wear` target (600x600). |
| [uas-target-xr](uas-target-xr/SKILL.md) | Configure the `xr` form-factor preset (1280x720, 240 dpi). |
| [uas-target-xr-bundle](uas-target-xr-bundle/SKILL.md) | Generate a complete overlay bundle and manifest for the `xr` target (1280x720). |

## Graphics & NVIDIA (1)

| Skill | Description |
|-------|-------------|
| [uas-nvidia-gpu-modes](uas-nvidia-gpu-modes/SKILL.md) | Maintain NVIDIA mode compatibility notes (nvidia-prolapse, glibc-shim, venus, software). |

## HAL Compatibility (14)

| Skill | Description |
|-------|-------------|
| [uas-hal-audio](uas-hal-audio/SKILL.md) | Configure the UAS audio HAL spec: PipeWire-first audio HAL (PulseAudio fallback, audio.primary.waydroid). |
| [uas-hal-audio-stage](uas-hal-audio-stage/SKILL.md) | Stage and verify the audio HAL config inside out/stage/hal/. |
| [uas-hal-automotive](uas-hal-automotive/SKILL.md) | Configure the UAS automotive HAL spec: Optional Automotive AIDL/HIDL HALs from waydroid-atv/android_hardware_interfaces. |
| [uas-hal-automotive-stage](uas-hal-automotive-stage/SKILL.md) | Stage and verify the automotive HAL config inside out/stage/hal/. |
| [uas-hal-binder](uas-hal-binder/SKILL.md) | Configure the UAS binder HAL spec: Minder, binderfs, and legacy /dev/binder transport metadata. |
| [uas-hal-binder-stage](uas-hal-binder-stage/SKILL.md) | Stage and verify the binder HAL config inside out/stage/hal/. |
| [uas-hal-camera](uas-hal-camera/SKILL.md) | Configure the UAS camera HAL spec: V4L2/PipeWire camera passthrough with virtual camera fallback. |
| [uas-hal-camera-stage](uas-hal-camera-stage/SKILL.md) | Stage and verify the camera HAL config inside out/stage/hal/. |
| [uas-hal-graphics](uas-hal-graphics/SKILL.md) | Configure the UAS graphics HAL spec: gralloc.gbm, hwcomposer.waydroid, and TID:<task># window naming. |
| [uas-hal-graphics-stage](uas-hal-graphics-stage/SKILL.md) | Stage and verify the graphics HAL config inside out/stage/hal/. |
| [uas-hal-tv](uas-hal-tv/SKILL.md) | Configure the UAS tv HAL spec: Optional TV AIDL/HIDL HALs from waydroid-atv/android_hardware_interfaces. |
| [uas-hal-tv-stage](uas-hal-tv-stage/SKILL.md) | Stage and verify the tv HAL config inside out/stage/hal/. |
| [uas-hal-wifi](uas-hal-wifi/SKILL.md) | Configure the UAS wifi HAL spec: jimdroid0 Ethernet bridge, mac80211_hwsim, and host PHY borrowing. |
| [uas-hal-wifi-stage](uas-hal-wifi-stage/SKILL.md) | Stage and verify the wifi HAL config inside out/stage/hal/. |

## Image Output (15)

| Skill | Description |
|-------|-------------|
| [uas-api-20-overlay-images](uas-api-20-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 20. |
| [uas-api-25-overlay-images](uas-api-25-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 25. |
| [uas-api-27-overlay-images](uas-api-27-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 27. |
| [uas-api-29-overlay-images](uas-api-29-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 29. |
| [uas-api-30-overlay-images](uas-api-30-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 30. |
| [uas-api-33-overlay-images](uas-api-33-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 33. |
| [uas-api-34-overlay-images](uas-api-34-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 34. |
| [uas-api-35-overlay-images](uas-api-35-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 35. |
| [uas-api-36-overlay-images](uas-api-36-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 36. |
| [uas-api-37-overlay-images](uas-api-37-overlay-images/SKILL.md) | Generate e2fsck-verified ext4 overlay system.img and vendor.img for API 37. |
| [uas-image-size-tuning](uas-image-size-tuning/SKILL.md) | Override automatic ext4 image sizing with --image-size-mb. |
| [uas-pack-rootfs](uas-pack-rootfs/SKILL.md) | Pack full compiled AOSP system and vendor rootfs trees into ext4 images. |
| [uas-sha256-manifest](uas-sha256-manifest/SKILL.md) | Compute and verify SHA-256 digests recorded in jimdroid-image.toml. |
| [uas-sparse-images](uas-sparse-images/SKILL.md) | Emit Android sparse images (*.sparse.img) via img2simg. |
| [uas-verify-ext4](uas-verify-ext4/SKILL.md) | Verify generated system.img and vendor.img with e2fsck and debugfs. |

## One-By-One Build (14)

| Skill | Description |
|-------|-------------|
| [uas-lineage-sync-shallow](uas-lineage-sync-shallow/SKILL.md) | Connect a shallow LineageOS tree via --src and uas-minimal.xml. |
| [uas-min-free-gb-check](uas-min-free-gb-check/SKILL.md) | Configure disk-space preflight thresholds with --min-free-gb. |
| [uas-prune-scratch](uas-prune-scratch/SKILL.md) | Minimize peak disk usage with --prune-after-step and clean-stage. |
| [uas-resume-build](uas-resume-build/SKILL.md) | Resume multi-step builds while preserving the rolling version string. |
| [uas-step-bundle](uas-step-bundle/SKILL.md) | Run and troubleshoot the `bundle` step in uas-build: Write staging-summary.txt and validate final bundle state. |
| [uas-step-clean-stage](uas-step-clean-stage/SKILL.md) | Run and troubleshoot the `clean-stage` step in uas-build: Delete intermediate stage/ files while keeping state, manifest, and .img files. |
| [uas-step-flavor](uas-step-flavor/SKILL.md) | Run and troubleshoot the `flavor` step in uas-build: Stage selected flavor metadata (vanilla-foss, microg, or gapps-ready). |
| [uas-step-hal](uas-step-hal/SKILL.md) | Run and troubleshoot the `hal` step in uas-build: Stage API-tier HAL metadata and Android.mk/Android.bp descriptors. |
| [uas-step-images](uas-step-images/SKILL.md) | Run and troubleshoot the `images` step in uas-build: Build e2fsck-verified ext4 system.img and vendor.img (overlay or rootfs). |
| [uas-step-manifest](uas-step-manifest/SKILL.md) | Run and troubleshoot the `manifest` step in uas-build: Compute SHA-256 checksums and emit jimdroid-image.toml. |
| [uas-step-preflight](uas-step-preflight/SKILL.md) | Run and troubleshoot the `preflight` step in uas-build: Check disk space, host tools, and initialize build.state. |
| [uas-step-sync-minimal](uas-step-sync-minimal/SKILL.md) | Run and troubleshoot the `sync-minimal` step in uas-build: Generate shallow clone-depth=1 uas-minimal.xml with bloat removed. |
| [uas-step-system](uas-step-system/SKILL.md) | Run and troubleshoot the `system` step in uas-build: Stage minimal-core package plan and uas-packages.mk. |
| [uas-step-vendor](uas-step-vendor/SKILL.md) | Run and troubleshoot the `vendor` step in uas-build: Stage vendor overlay (hosthals.xml, hostaidls.conf, uas.prop, pc.xml, file_contexts). |

## Quality & Policy (5)

| Skill | Description |
|-------|-------------|
| [jims-rolling-release](jims-rolling-release/SKILL.md) | Adopt Jim's Rolling Release Policy (yymmdd-<6commitcode> or <tier>-yymmdd-<6commitcode> UTC date + short Git hash) for any software project, build system, CI pipeline, or package recipe. |
| [little-meat-proxy](little-meat-proxy/SKILL.md) | Apply the Little Meat Proxy (LMP) policy globally to any software project — inspired by nomeatproxy.com, keeping LLM assistance and human critical thinking working together honestly. |
| [uas-check-suite](uas-check-suite/SKILL.md) | Run the full UAS config, image, manifest, and Markdown link validator. |
| [uas-lmp-audit](uas-lmp-audit/SKILL.md) | Enforce Little Meat Proxy (LMP) honesty rules in UAS. |
| [uas-rolling-version](uas-rolling-version/SKILL.md) | Maintain rolling release format api<N>-yymmdd-<6commitcode>. |

## VINTF & Compatibility (5)

| Skill | Description |
|-------|-------------|
| [uas-vintf-fcm-202404](uas-vintf-fcm-202404/SKILL.md) | Align API 35 (LineageOS 22.0) with VINTF FCM level 202404. |
| [uas-vintf-fcm-202504](uas-vintf-fcm-202504/SKILL.md) | Align API 36 (LineageOS 23.0) with VINTF FCM level 202504. |
| [uas-vintf-fcm-202604](uas-vintf-fcm-202604/SKILL.md) | Align API 37 (LineageOS 24.0) with VINTF FCM level 202604. |
| [uas-vintf-fcm-7](uas-vintf-fcm-7/SKILL.md) | Align API 33 (LineageOS 20.0) with VINTF FCM level 7. |
| [uas-vintf-fcm-8](uas-vintf-fcm-8/SKILL.md) | Align API 34 (LineageOS 21.0) with VINTF FCM level 8. |

## Vendor Overlay (5)

| Skill | Description |
|-------|-------------|
| [uas-overlay-file-contexts](uas-overlay-file-contexts/SKILL.md) | Maintain SELinux file_contexts for /odm_extra, /vendor_extra, /run, /var, /tmp. |
| [uas-overlay-hostaidls-conf](uas-overlay-hostaidls-conf/SKILL.md) | Maintain hostaidls.conf AIDL host passthrough allowlist. |
| [uas-overlay-hosthals-xml](uas-overlay-hosthals-xml/SKILL.md) | Maintain hosthals.xml HIDL host passthrough allowlist. |
| [uas-overlay-pc-xml](uas-overlay-pc-xml/SKILL.md) | Manage pc.xml android.hardware.type.pc desktop feature flag. |
| [uas-overlay-uas-prop](uas-overlay-uas-prop/SKILL.md) | Maintain default uas.prop values (SetupWizard disabled, sRGB=1, ADB=5505). |
