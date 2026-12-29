---
name: uas-nvidia-gpu-modes
description: "Maintain NVIDIA mode compatibility notes (nvidia-prolapse, glibc-shim, venus, software)."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Graphics & NVIDIA"
  repo: "jimedranddotorg/uas"
---

# Uas Nvidia Gpu Modes

Maintain NVIDIA mode compatibility notes (nvidia-prolapse, glibc-shim, venus, software).

## Source of Truth

- `docs/NVIDIA-and-GPU.md`
- `hal/graphics/hal.conf`

## When to Use

Use when updating GPU requirements per API tier.

## Procedure

1. Verify supported modes in `api-*/compat.conf` and `docs/NVIDIA-and-GPU.md`.

## Verification

Run `./scripts/uas-check`.

## Notes

Keep vanilla-foss as the default flavor and never bundle proprietary GApps binaries.
