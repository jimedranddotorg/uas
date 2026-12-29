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

## "`image kind: uas-overlay`" vs "`rootfs`"

When you run `uas-build --step images` without `--system-dir` and `--vendor-dir`, UAS builds real, `e2fsck`-verified ext4 **overlay** images containing the staged UAS configuration tree (`uas.prop`, `hosthals.xml`, `hostaidls.conf`, `file_contexts`, `pc.xml`, `uas-packages.mk`, HAL and flavor metadata). That gives you inspectable images right away without needing 150+ GiB of AOSP source.

Once you compile real Android rootfs directories inside your AOSP/LineageOS tree, pack them into full bootable images with:

```bash
./scripts/uas-build --api 34 --out out --resume --system-dir /path/to/system --vendor-dir /path/to/vendor --step images
./scripts/uas-build --api 34 --out out --resume --step manifest
./scripts/uas-build --api 34 --out out --resume --step bundle
```

Add `--sparse` if you also want Android sparse images (`*.sparse.img`) via `img2simg`.

## `jimdroid-image.toml` Rejected by Jimdroid

Jimdroid requires `api_level >= 20`. Make sure you didn't leave an empty file or edit `api_level` below 20, and run `./scripts/uas-check` to validate your generated manifest.

Still stuck? Share your `uas-build` command and the contents of `out/build.state` in an issue so we can help you debug.
