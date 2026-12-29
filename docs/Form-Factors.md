# Form Factors

UAS ships seven form-factor presets under `targets/`. Each preset adjusts default display resolution, DPI, orientation, input mode, and multi-window flags. Jimdroid can override resolution and DPI at runtime whenever you want.

| Target | Resolution | DPI | Orientation | Multi-Window | Notes |
|--------|------------|-----|-------------|--------------|-------|
| `pc` *(primary)* | `1280x720` | `160` | Landscape | Yes | Enables `pc.xml` (`android.hardware.type.pc`) and hardware keyboard defaults. |
| `phone` | `480x800` | `280` | Portrait | No | Standard/foldable phone preset; marks `telephony` as an optional group to keep. |
| `tablet` | `1280x800` | `160` | Landscape | Yes | Tablet layout with split-screen friendly DPI. |
| `tv` | `1920x1080` | `240` | Landscape | No | Living-room D-pad/keyboard/gamepad preset. |
| `automotive` | `1280x720` | `160` | Landscape | No | Head-unit landscape display for infotainment testing. |
| `wear` | `600x600` | `320` | Square | No | Adjustable square smartwatch layout; open-source environment where permitted. |
| `xr` | `1280x720` | `240` | Landscape | Yes | 16:9 default resolution for XR/spatial app testing. |

Select a target with `--target`:

```bash
./scripts/uas-build --api 34 --target tablet --arch x86_64 --dry-run
```
