# Intake: v7 wave 2 contract gaps and wave 1 follow-ups

- **Status:** Frozen, approved by the architect on 2026-12-15.
- **Date:** 2026-12-15
- **Branch:** `release/v7` (synced with `origin/release/v7` at `1c206f5`)
- **Input mode:** Mixed input. Agreed Wave 2 items in
  `.state/archive/skill-audit-review/15-dec-agreed-fix-waves.md`,
  reconciled with five confirmed findings from the architect's
  Wave 1 `/review`.
- **Targets:** `triage`, `design`, `plan`, `execute`, `ship`,
  `pivot`, `init`, `scope`, `orient`, `roadmap`, `defend`,
  `challenge`, `practice`, `README.md`, `docs/cheatsheet.md`, and
  `.state/conventions.md`.
- **Related:** Follows `2026-12-15-v7-wave1-blockers`; Wave 3 polish
  and Wave 4 formal `v7.0.0` release follow on `release/v7`.

## Problem

1. Wave 1 review surfaced five small follow-ups: saved quick
   estimates in `roadmap.md` have no `**Status:** Estimate` marker;
   `ship:135` deletes any `.state/resume.md` unconditionally;
   `pivot:116` lacks a retry-unchanged option for `Active`/`Failed`
   phases; `orient:85-87` conflates in-progress git operations with
   fetch failures; and `execute:155` exceeds 72 UTF-8 bytes.
2. Eleven cross-skill `.state/` and contract gaps remain across the
   pipeline, `triage`, `roadmap`, `orient`, `defend`, and the
   `learning.md` template, plus `README.md` and `docs/cheatsheet.md`
   doc sync for Wave 2 contract changes.

## Classification

- `triage`: missing decision-tree branch and output template for
  Mode 2.
- `design`, `plan`, `execute`, `ship`, `pivot`, `init`, `scope`,
  `orient`, `roadmap`, `defend`: contract mismatches, missing entry
  or fallback gates, and status/checkbox sync gaps.
- `practice`, `challenge`, `defend`, `orient`: shared `learning.md`
  template drift.
- `README.md`, `docs/cheatsheet.md`, `.state/conventions.md`: docs
  drift tied to Wave 2 contract changes.

## Evidence

- `.state/archive/skill-audit-review/15-dec-agreed-fix-waves.md`
  Wave 2 section and Resolved Architect Decisions 2 and 3.
- Wave 1 `/review` findings verified against `1c206f5`:
  `roadmap:52-53`, `ship:135`, `pivot:116`, `orient:85-87`, and
  `execute:155` (73 UTF-8 bytes).
- `triage:34-36,88-142` declares Mode 2 with no Steps 3-5 branch.
- `plan:91-95,173-174` and `execute:166-173` mismatch on Phase 0,
  Self-Audit lines, and `design` label mapping.
- `practice:163-178` diverges from `challenge:140-152`,
  `defend:112-124`, and `orient:122-134`.

## Confirmed Decisions

- Fold the five confirmed Wave 1 review follow-ups into Wave 2.
- Make local `.state/roadmap.md` plus paste-ready issues first-class
  at Step 6, with `gh` as an optional Step 7 publish step.
- Emit `Context Status: INIT-REQUIRED` in `orient` only when `init`
  is needed and cannot finish in the same turn.
- Keep `README.md` and `docs/cheatsheet.md` synced in the same
  campaign for Wave 2 contract changes, without adding install steps
  to `docs/cheatsheet.md`.
