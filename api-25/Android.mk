# UAS API 25 (Android 7.1.2 Nougat) legacy HAL1 overlay
LOCAL_PATH := $(call my-dir)

# HAL generation : HAL1
# Binder mode    : Minder / legacy /dev/binder (32-bit/64-bit compat)
# SELinux        : permissive/adaptive, seccomp disabled where needed
# Default flavor : vanilla-foss (F-Droid + F-Droid Privileged Extension)
