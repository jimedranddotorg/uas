# UAS API 27 (Android 8.1 Oreo) — early Treble HIDL build overlay
# Transitional tier: uses Android.mk alongside early Treble HIDL interfaces.
LOCAL_PATH := $(call my-dir)

UAS_API_LEVEL := 27
UAS_HAL_GENERATION := hidl
UAS_BINDER_MODES := minder,binderfs,legacy
UAS_SELINUX_MODE := permissive
UAS_SECCOMP_MODE := adaptive
UAS_MULTILIB := 32+64
UAS_DEFAULT_FLAVOR := vanilla-foss
UAS_ADB_PORT := 5505

UAS_CORE_HAL_MODULES := \
    audio.primary.waydroid \
    gralloc.gbm \
    hwcomposer.waydroid \
    gatekeeper.waydroid \
    memtrack.waydroid
