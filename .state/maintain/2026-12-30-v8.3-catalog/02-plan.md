# Plan: v8.3 catalog

- **Status:** Frozen, approved by the architect on 2026-12-30.
- **Objective:** Skills save short entries as work changes, without
  weakening any stop or approval gate.

## Edits

1. Add a shared `## Catalog Rule` before `## Process` in `scope`,
   `design`, `plan`, `execute`, `drive`, `pivot`, `ship`, `fast`,
   `triage`, `review`, `roadmap`, and `maintain`.
2. Fix the rules it clashes with: the target-file limit in `execute`,
   "read-only" in `triage` and `review`, and the last line of a
   `drive` report.
3. `drive`: the phase agent saves each phase. `drive` saves only a
   stop and the finish.
4. `init` asks once whether to catalog the repo. `init` and `orient`
   ignore `catalog.md` when they read live state.
5. `check-skills.sh` checks the shared block.

## Gate

- `evals` gate cases pass before and after.
- A long `scope` session misses few saves. Often → stop and report.

## Later, With Approval

README, cheatsheet, `conventions.md`, version 8.3.0, commit, and PR.
