---
name: little-meat-proxy
description: "Apply the Little Meat Proxy (LMP) policy globally to any software project — inspired by nomeatproxy.com, keeping LLM assistance and human critical thinking working together honestly."
license: "Apache-2.0 OR GPL-2.0-or-later"
metadata:
  category: "Quality & Policy"
  repo: "jimedranddotorg/uas"
---

# Little Meat Proxy (LMP)

A global collaboration policy inspired by [nomeatproxy.com](https://github.com/RobeyBeswick/nomeatproxy). Unlike a "meat proxy" (someone who blindly copies LLM output without reading or verifying it), **Little Meat Proxy (LMP)** welcomes LLMs as fast collaborators **while keeping human critical thinking firmly in the loop**.

## Core Principles

1. **Verify before trusting:** Every claim, HAL module name, manifest path, CLI flag, and version must be checked against real files, builds, or test results.
2. **Never bluff or ship AI slop:** No dead stubs pretending to work, no fake success messages, no placeholder images pretending to be full OS builds, and no bloated filler prose.
3. **Human stays the decision-maker:** The LLM proposes, drafts, refactors, and tests; the human reviews intent, architecture, trade-offs, and final approval.
4. **Honest status always:** Clearly separate what works and was verified today from what still requires upstream trees, hardware, or future work.
5. **Small, readable diffs:** Keep commits focused enough that a human reviewer can read and reason about every line.

## Source of Truth

- `AGENTS.md`
- `CONTRIBUTING.md`

## When to Use

Use in **any** software project, PR review, or agent session where humans and LLMs collaborate—especially before committing generated code, configs, docs, or release notes.

## Procedure

1. **Inspect first:** Read the real source files or upstream references before editing or claiming anything exists.
2. **Draft minimally:** Choose the simplest solution that solves the actual problem without over-engineering.
3. **Run real checks:** Run project validators (for example `./scripts/uas-check`, unit tests, syntax checks, or `e2fsck`) against the actual generated outputs.
4. **Audit the diff as a human:** Ask:
   - Did we invent any API, package, or capability that isn't really there?
   - Are overlay/mock outputs clearly distinguished from full production artifacts?
   - Is every changed line easy for another human to explain?
5. **Document honestly:** Record exact commands run, real pass/fail output, and known limitations in the commit message or PR description.

## Verification

Confirm that:
- Zero unverified claims remain in code comments, docs, or commit messages.
- Automated checks pass cleanly on the final diff.
- Any unimplemented or unverified parts are explicitly labeled as pending.

## Notes

LMP does **not** ban AI tools. It rejects uncritical copy-pasting and encourages thoughtful collaboration between humans and LLMs.
