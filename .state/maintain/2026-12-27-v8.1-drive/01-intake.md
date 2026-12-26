# Intake: v8.1 drive

- **Status:** Frozen, approved by the architect on 2026-12-27.
- **Date:** 2026-12-27
- **Branch:** `v8.1` at `b23a816`, local only
- **Input mode:** Direct conversation. `drive` itself goes through
  `forge`. This campaign aligns the existing skills and docs with it.
- **Targets:** `execute`, `plan`, `pivot`, `ship`, README, cheatsheet,
  tech-talk README, `MIGRATING.md`, `conventions.md`, manifests,
  `evals/`.

## What the Architect Asked For

- A driver that takes a range of phases, closes each one fully, and
  moves to the next on its own, with a fresh agent per phase.
- It stops and asks on a failure, a divergence, a design decision, the
  3-Strike Rule, or manual work.
- It commits each phase as `Phase N: <summary>` and never pushes.
- It reports after every phase in a fixed Markdown format that ends
  with "Now starting Phase N".
- It may add a small missing file by its own judgment when that is the
  only cause of a divergence. The architect's example: a scan in phase
  A2 flagged one regular expression in a file that A1 owned.
- The working principles don't change. `drive` is the opt-in for large
  runs, with the architect still in the loop.

## Classification

- `plan` template tells every phase to wait for approval and never
  commit unasked. That contradicts an approved range. Stop-rule
  problem.
- `ship` assumes there is something left to commit. Heuristic gap.
- The `Phase N:` format was in use but not written down. Docs drift.
