# UAS Audio HAL

Bridges Android audio across all API generations to host **PipeWire** (default) with **PulseAudio** fallback:
- **API 20–25:** legacy `audio.primary`
- **API 26–30:** HIDL `android.hardware.audio`
- **API 31+:** AIDL audio HAL
