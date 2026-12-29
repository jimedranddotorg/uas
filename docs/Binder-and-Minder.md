# Binder & Minder

Android processes talk to each other through **Binder** IPC. Jimdroid and UAS support three transports so images work across modern Linux kernels, older distributions, and Minder-enabled hosts.

## Probe Order

Jimdroid probes transports automatically when `binder_mode = "auto"` in `jimdroid-image.toml`:

1. **Minder (`/dev/minder`)** — `jimedranddotorg/minder` cross-platform binder IPC driver.
2. **Kernel `binderfs` (`/dev/binderfs/binder-control`)** — modern mainline Linux dynamic binder nodes (`binder`, `hwbinder`, `vndbinder`).
3. **Legacy `/dev/binder*`** — older kernel setups and KitKat/Nougat compatibility paths.

## API Tier Notes

- **API 20–25 (HAL1):** Uses `minder` or `legacy`. Watch out for 32-bit vs 64-bit binder ioctl sizing when running 32-bit KitKat userland on a 64-bit host kernel.
- **API 27–35 (HIDL & AIDL):** Supports `minder`, `binderfs`, and `legacy`. Both `hosthals.xml` (HIDL) and `hostaidls.conf` (AIDL) are staged by `uas-build --step vendor`.
- **API 36–37 (AIDL):** Focuses on `minder` and `binderfs`.

To lock a manifest to one mode instead of auto-probing, edit `binder_mode` in `jimdroid-image.toml` to `"minder"`, `"binderfs"`, or `"legacy"`.
