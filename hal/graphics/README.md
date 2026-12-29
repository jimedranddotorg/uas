# UAS Graphics HAL

Unified `gralloc` / `hwcomposer` matrix across Android API 20..36+:
- **API 20–25 (HAL1):** legacy framebuffer + DRM/GBM + software fallback
- **API 26–30 (HIDL):** `graphics.allocator` / `graphics.composer` + Mesa/VirGL + SwiftShader
- **API 31+ (AIDL):** AIDL allocator/composer + Mesa/VirGL/Venus + llvmpipe/SwiftShader
- **Layer hook:** preserves `TID:<task>#...` per-app window naming for Waydroid/Lapis/Jimdroid hosts
