# NVIDIA & GPU Modes

Running Android containers on proprietary NVIDIA GPUs has always been tricky. UAS tracks the same four modes reimplemented in **Jimdroid** (informed by `waydroid-nvidia-0.4.0`):

| Mode | Where It Applies | Notes |
|------|------------------|-------|
| `nvidia-prolapse` | API 33–34 (`lineage-20.0` / `21.0`) | Default native path when driver prerequisites are met. |
| `glibc-shim` | API 33–34 (NVIDIA branch `>= 550`) | Uses host glibc shim libraries alongside the EGL front end. |
| `venus` | API 33–36+ | Virtio Vulkan over `virglrenderer` vtest (`vulkan.virtio.so` for both `x86_64` and `x86`). |
| `software` | All API tiers (API 20–36+) | Automatic SwiftShader fallback for VMs, legacy tiers, or unsupported GPUs. |

## Important Details for Builders

- **Keep ABIs separate:** On `x86_64` multilib builds, 64-bit and 32-bit Vulkan drivers stay in `vendor/lib64/hw/vulkan.virtio.so` and `vendor/lib/hw/vulkan.virtio.so`. Never flatten them into one directory.
- **High-refresh displays:** On LineageOS 20 (API 33), `waydroid-nvidia` applies a SurfaceFlinger vsync snap-window patch for monitors above `166.7 Hz`.
- **sRGB integer flag:** Keep `debug.sf.treat_170m_as_sRGB=1` in `uas.prop` (`1`, not `true`, because SurfaceFlinger parses it with `atoi()`).
- **Don't run AOSP `envsetup.sh` under `set -u`:** AOSP's shell scripts reference unset variables, so keep `set +u` if you wrap `envsetup.sh` in your own build script.

When you run `uas-build --step vendor`, the supported NVIDIA modes for your selected API tier are written into `stage/vendor/uas.prop` as `persist.uas.nvidia_modes=...`.
