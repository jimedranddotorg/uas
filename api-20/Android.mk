# UAS API 20 (Android 4.4 KitKat) legacy HAL1 overlay
LOCAL_PATH := $(call my-dir)

# Placeholder feature flags for legacy API 20 targets:
#   - HAL generation : HAL1
#   - Binder mode    : Minder / legacy /dev/binder (32-bit/64-bit compat)
#   - SELinux        : permissive/adaptive, seccomp disabled where needed
#   - Default flavor : vanilla-foss (F-Droid + F-Droid Privileged Extension)
