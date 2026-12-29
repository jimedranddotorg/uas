# Build Profiles & Debloat

Stock Android trees are huge because they bundle everything for phones, carriers, printing, sample wallpapers, and dozens of unused hardware stacks.

Jimdroid does not need most of that. The `minimal-core` profile trims images down to what actually matters:

- **Graphics & windows:** `gralloc.gbm`, `hwcomposer.waydroid` (with `TID:<task>#...` multi-window naming), Mesa/VirGL/Venus, or SwiftShader fallback.
- **Audio & camera:** PipeWire-first audio (PulseAudio fallback) and V4L2/PipeWire camera passthrough.
- **Networking:** `jimdroid0` Ethernet bridge plus optional Wi-Fi (`mac80211_hwsim` or borrowed host PHY).
- **IPC:** Minder (`/dev/minder`), kernel `binderfs`, or legacy `/dev/binder`.
- **Developer access:** `adbd` ready on localhost port `5505` (containers).
- **Everyday basics:** `Settings`, `SystemUI`, `PackageInstaller`, `DocumentsUI`, `MediaProvider`, keyboard (`LatinIME`), and WebView.

See [minimal-core.conf](minimal-core.conf) and [exclude-bloat.list](exclude-bloat.list) for the exact lists.

## What Gets Removed?

- Setup wizards (`SetupWizard`, `Provision`) that stall headless or desktop boots.
- Cellular telephony, SMS, carrier config, and SIM toolkit apps (unless a `phone` target explicitly asks for them).
- NFC, FM radio, print spoolers, live wallpapers, easter eggs, and stock email/music apps.
- Upstream graphics trees (`libdrm`, `mesa3d`, `minigbm`) replaced by container-friendly forks.

If a package you need is listed in `exclude-bloat.list`, remove its line or add a custom profile before running `uas-build --step system`.
