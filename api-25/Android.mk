# UAS API 25 (Android 7.1.2 Nougat) — legacy HAL1 build overlay
# Used inside AOSP/LineageOS 14.1 trees with GNU Make (Android.mk).
LOCAL_PATH := $(call my-dir)

UAS_API_LEVEL := 25
UAS_HAL_GENERATION := hal1
UAS_BINDER_MODES := minder,legacy
UAS_SELINUX_MODE := permissive
UAS_SECCOMP_MODE := adaptive
UAS_MULTILIB := 32+64
UAS_DEFAULT_FLAVOR := vanilla-foss
UAS_ADB_PORT := 5505

UAS_CORE_HAL_MODULES := \
    audio.primary.waydroid \
    gralloc.gbm \
    hwcomposer.waydroid \
    gatekeeper.waydroid
