# Plan: v8.1 drive

**Status:** Frozen, approved by the architect on 2026-12-27. The Small
Fix Rule was added by the architect during the work, the same day.

## Objective

Let an approved range run phase by phase without changing how
`execute` works by hand.

## Edits

1. **`execute`:** asked to commit a phase → `Phase [N]: [summary]`.
2. **`plan`:** the template's approval and commit rules accept an
   approved `drive` range. The closing line offers `drive`.
3. **`pivot`:** the closing line offers `drive`.
4. **`ship`:** handle phases that are already committed.
5. **Docs:** README, cheatsheet, tech-talk README, `MIGRATING.md`, and
   `conventions.md`. The four principles stay.
6. **Manifests:** 21 skills, version 8.1.0.
7. **`evals/`:** range, divergence, manual check, and small fix cases.

## Verification

- Claude, in throwaway repos with real tests and commits: a range, a
  manual pause with an answer, a divergence, both small-fix cases, and
  eight phases in a row.
- Antigravity: the same behavior where the CLI allows it.
- The existing `execute` cases, `check-skills.sh`, and both plugin
  validators.

## Risk

Medium. The human gate between phases moves to the start of the range.
The recheck, the stop conditions, and a commit per phase replace it.
