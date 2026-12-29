# UAS API 20 (Android 4.4 KitKat) — legacy HAL1 build overlay
# Used inside AOSP/LineageOS trees that still use GNU Make (Android.mk).
LOCAL_PATH := $(call my-dir)

UAS_API_LEVEL := 20
UAS_HAL_GENERATION := hal1
UAS_BINDER_MODES := minder,legacy
UAS_SELINUX_MODE := permissive
UAS_SECCOMP_MODE := disabled
UAS_MULTILIB := 32
UAS_DEFAULT_FLAVOR := vanilla-foss
UAS_ADB_PORT := 5505

# Core compatibility modules targeted for legacy KitKat builds:
UAS_CORE_HAL_MODULES := \
    audio.primary.waydroid \
    gralloc.gbm \
    hwcomposer.waydroid
