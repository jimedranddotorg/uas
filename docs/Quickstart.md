# Quickstart

You don't need a massive SSD just to try UAS or prepare a Jimdroid image manifest. Here is the fastest way to get started.

## 1. Clone and Make Scripts Executable

```bash
git clone https://github.com/jimedranddotorg/uas.git
cd uas
chmod +x scripts/uas-build scripts/uas-check
```

## 2. Run the Built-In Checks

This confirms every API tier, flavor, target, HAL config, vendor overlay, one-by-one build step, and internal Markdown link is valid:

```bash
./scripts/uas-check
```

## 3. Preview a Build Matrix

Use `--dry-run` to see the exact version string, HAL generation, upstream base branch, binder modes, and storage guide without touching disk:

```bash
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --dry-run
```

Want to try a nostalgic KitKat wear build?

```bash
./scripts/uas-build --api 20 --flavor vanilla-foss --target wear --arch x86 --dry-run
```

## 4. Emit a `jimdroid-image.toml` Manifest

Jimdroid reads `jimdroid-image.toml` to know which API tier, architecture, flavor, form factor, and checksums belong to an image bundle:

```bash
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --emit-manifest --out out
cat out/jimdroid-image.toml
```

If you already have `system.img` and `vendor.img` inside `out/`, UAS automatically computes their SHA-256 checksums for you.

## Next Steps

- Low on storage? Follow the [One-By-One Build Guide](One-By-One-Build.md).
- Want to see what gets trimmed out? Read [Flavors & Debloat](Flavors-and-Debloat.md).
- Checking older Android compatibility? Visit the [API Matrix](API-Matrix.md).
