# Rolling Release Policy

UAS follows a rolling release schedule paired with **Jimdroid**.

## Version Format

Every UAS manifest and build uses:

```text
api<N>-yymmdd-<6commitcode>
```

For example:

```text
api34-261229-7141be
```

- `api<N>` — Android API level (`api20` through `api37+`).
- `yymmdd` — UTC build date.
- `<6commitcode>` — short Git commit hash of the UAS repository (`nogit0` if built outside a Git checkout).

When you use `--resume` during a [One-By-One Build](One-By-One-Build.md), `uas-build` reads `out/build.state` so every step keeps the exact same version string even across midnight UTC or after cleaning temporary files.

## Quality Standard (LMP)

We follow the **Little Meat Proxy (LMP)** policy:

- No fake HAL stubs or empty `.img` placeholders.
- No claiming a build works on an API tier until someone verifies it on real files.
- Keep commits small, readable, and passing `./scripts/uas-check`.
