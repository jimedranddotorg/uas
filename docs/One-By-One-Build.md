# One-By-One Build Guide (Low Storage)

A full AOSP or LineageOS checkout with Git history, unused device trees, telephony apps, and build intermediates can easily eat **150 to 200+ GiB** of disk space. Most Jimdroid users don't have that spare room—and Jimdroid doesn't need most of those extra features anyway.

UAS solves this with a **one-by-one build workflow**. Instead of fetching and holding everything at once, you prepare, stage, and prune one piece at a time.

## Why It Saves Space

1. **Shallow manifests (`clone-depth=1`):** Skips decades of Git history you don't need just to build an image.
2. **Debloated package list (`minimal-core`):** Drops SetupWizard, carrier/telephony bloat (unless requested), NFC, print spoolers, live wallpapers, and replaced graphics trees.
3. **Resumable staging (`build.state`):** Keeps the same rolling version (`api<N>-yymmdd-<6commitcode>`) across every step, even if you stop and free disk space between runs.
4. **Automatic pruning (`--prune-after-step` + `clean-stage`):** Deletes temporary scratch files right after each step finishes while keeping your final manifest, `build.state`, and any compiled `.img` files.

## View the Steps

```bash
./scripts/uas-build --list-steps
```

| Step | What It Does |
|------|--------------|
| `preflight` | Checks free disk space, host tools (`git`, `awk`, `df`, optional `repo`), and matrix configs. Writes `out/build.state`. |
| `sync-minimal` | Generates `out/stage/local_manifests/uas-minimal.xml` with bloat projects removed. |
| `hal` | Stages the API tier's `compat.conf`, `Android.mk`/`Android.bp`, and HAL specs. |
| `vendor` | Stages `hosthals.xml`, `hostaidls.conf`, `uas.prop`, `file_contexts`, and `pc.xml` (for `pc`). |
| `system` | Stages `minimal-core.conf`, `exclude-bloat.list`, and generates `uas-packages.mk`. |
| `flavor` | Stages your chosen flavor (`vanilla-foss`, `microg`, or `gapps-ready`). |
| `images` | Builds `e2fsck`-verified ext4 `system.img` and `vendor.img` (plus optional `--sparse` via `img2simg`). Uses `--system-dir`/`--vendor-dir` for full rootfs images, or packs the staged UAS overlay tree when omitted. |
| `manifest` | Computes SHA-256 checksums for `system.img`/`vendor.img` and writes `out/jimdroid-image.toml`. |
| `bundle` | Verifies produced images and writes `out/staging-summary.txt`. |
| `clean-stage` | Deletes intermediate `out/stage/` files while keeping `build.state`, `jimdroid-image.toml`, and `.img` files. |

## Step-by-Step Example

```bash
OUT="out-api34"

./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --step preflight
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --resume --prune-after-step --step sync-minimal
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --resume --prune-after-step --step hal
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --resume --prune-after-step --step vendor
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --resume --prune-after-step --step system
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --resume --prune-after-step --step flavor
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --resume --prune-after-step --step images
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --resume --step manifest
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --resume --step bundle
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --out "$OUT" --resume --step clean-stage
```

## Connecting a Real AOSP / LineageOS Tree

When you are ready to compile actual `system.img` and `vendor.img` binaries on a machine with enough room (or an external drive), pass `--src /path/to/tree`:

```bash
./scripts/uas-build --api 33 --target pc --arch x86_64 --src /mnt/android/lineage-20 --out out-api33 --step sync-minimal
```

Copy the generated `out-api33/stage/local_manifests/uas-minimal.xml` into your tree's `.repo/local_manifests/` folder and sync shallowly:

```bash
repo sync --current-branch --no-clone-bundle --no-tags -j4
```

Then build just the pieces you need (for example, `m surfaceflinger` first when iterating on display patches, or `m systemimage vendorimage` for the final images).

## Honest Caveat

If your drive has less space than the tier's recommended minimum (see [API Matrix](API-Matrix.md)), `preflight` prints a helpful warning rather than crashing. You can still generate manifests, overlays, and staging plans on a small laptop! If you want to silence the warning during testing, pass `--min-free-gb 0`.
