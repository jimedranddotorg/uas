# Troubleshooting

Here are quick fixes for the most common issues when preparing or staging UAS images.

## "Free space is below X GiB" during `preflight`

That's a friendly warning, not a crash. Full AOSP trees are huge, so UAS warns you early before you fill up your root disk.

What you can do:

1. Use the [One-By-One Build Guide](One-By-One-Build.md) with `--resume --prune-after-step`.
2. Run `--step clean-stage` after you finish inspecting staged files.
3. Pass `--out /path/to/external-drive/out` to put staging and images on another disk.
4. Pass `--min-free-gb 0` when you are only testing manifests or overlays locally.

## "`repo`: not installed"

That is completely fine if you are only running `uas-build` for dry runs, manifests, debloat plans, or staging. You only need Google's `repo` tool when you sync a real AOSP or LineageOS source tree.

## "`system.img` / `vendor.img`: not built yet"

That's expected when no `--src <dir>` AOSP/LineageOS tree is attached. UAS never creates fake empty `.img` files pretending to be Android images. Once you compile real images inside your source tree and place them in `out/`, re-run:

```bash
./scripts/uas-build --api 34 --out out --resume --step manifest
./scripts/uas-build --api 34 --out out --resume --step bundle
```

UAS will then compute real SHA-256 checksums and mark the bundle complete.

## `jimdroid-image.toml` Rejected by Jimdroid

Jimdroid requires `api_level >= 20`. Make sure you didn't leave an empty file or edit `api_level` below 20, and run `./scripts/uas-check` to validate your generated manifest.

Still stuck? Share your `uas-build` command and the contents of `out/build.state` in an issue so we can help you debug.
