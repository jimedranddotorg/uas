# Contributing to UAS

Thanks for helping make Universal Android Subsystem better! Whether you're reviving an older Android release, refining debloat rules, or tuning a form-factor target, keeping changes small and honest makes reviews fast for everyone.

## Before You Send a Patch

1. Read [AGENTS.md](AGENTS.md) for our Little Meat Proxy (LMP) and zero-slop rules.
2. Run the local validation suite:
   ```bash
   ./scripts/uas-check
   ```
3. Check that internal Markdown links still resolve (included in `uas-check`).
4. Make sure any new HAL module name or property matches a real upstream file in AOSP, LineageOS, or `android_hardware_waydroid` / `android_vendor_waydroid`.

## Good First Contributions

- Refining `profiles/exclude-bloat.list` for a specific API tier (explain what you removed and why it's safe).
- Testing `sync-minimal` shallow manifests against a real LineageOS or AOSP branch and reporting exact disk usage.
- Updating `api-20/compat.conf` or `api-25/compat.conf` with verified legacy 32-bit binder/Minder notes.
- Adding clearer troubleshooting steps for low-storage machines.

## Style Notes

- Keep docs short, clear, and friendly. Avoid idioms and explain Android jargon briefly.
- Be honest about what you tested versus what still needs a full AOSP build.
- Keep `vanilla-foss` as the default flavor and never commit proprietary binaries or GApps APKs.

Not sure if an idea fits? Open an issue first and we can talk through it together.
