# Intake: v7 wave 1 workflow blockers

- **Status:** Frozen, approved by the architect on 2026-12-15.
- **Date:** 2026-12-15
- **Branch:** `release/v7` (branched from `bed5d5d`, keeping local
  3-line Field Note edit in `.state/conventions.md`)
- **Input mode:** Mixed input. Reconciled dual-agent audit in
  `.state/archive/skill-audit-review/15-dec-agreed-fix-waves.md`,
  reviewed with `/review`, and confirmed by the architect.
- **Targets:** `execute`, `ship`, `init`, `orient`, `maintain`,
  `fast`, `review`, `pivot`, `roadmap`, `scope`, `design`, `plan`,
  and `.state/conventions.md`.
- **Related:** Waves 2 and 3 follow in separate campaigns on
  `release/v7`, ending with Wave 4 formal v7.0.0 release.

## Problem

Five confirmed blocker defects can halt or corrupt real workflow runs
across tools, models, and repo setups:

1. `execute` and `ship` have no path for `Manual:` checks or repos
   without build, test, or lint commands, so this repo cannot run
   `execute` cleanly on itself.
2. `Git Sync Rule` stops on non-git directories, local-only repos,
   unborn HEAD, and branches without upstream, and `orient`'s
   exceptions contradict its Outcome Contract.
3. `pivot` classifies only `Completed` and `Pending` phases, leaving
   aborted `Active` or `Failed` phases and partial worktree edits
   unhandled.
4. `roadmap` publishes local `#1`/`#2` dependency numbers verbatim to
   GitHub, omits epic ID tracking and `Published` status, never
   fetches existing labels, and mixes `gh` `{owner}/{repo}` tokens
   with substituted placeholders.
5. `Resume Rule` never deletes `.state/resume.md` on completion in
   seven skills, relies on unintrospectable context-low triggers, and
   drifted from verbatim in `execute`, `ship`, and `maintain`.

## Classification

- `execute`, `ship`: decision-tree gap and stop-rule problem.
- `init`, `orient`, `maintain`, `fast`, `review`: stop-rule problem
  and environment-boundary gap.
- `pivot`: decision-tree gap on `Active` and `Failed` states.
- `roadmap`, `init`, `orient`: contract bug and stop-rule gap.
- `Resume Rule` across 9 skills and `.state/conventions.md`: wording
  drift and lifecycle bug.

## Evidence

- `.state/archive/skill-audit-review/15-dec-antigravity-skill_audit_report.md`
- `.state/archive/skill-audit-review/15-dec-claude-audit_review.md`
- `.state/archive/skill-audit-review/15-dec-agreed-fix-waves.md`
- `conventions.md:96` confirms this repo has no build, test, lint, or
  CI pipeline while `execute:151-153,177` requires runnable commands.
- `init:58-70`, `orient:48-49,62-83`, and `maintain:98-117` run
  `git fetch --prune` and `git pull --ff-only` with no local-only or
  non-git guard.
- `pivot:110-113,175-180` omits `Active` and `Failed` phases.
- `roadmap:201,228-272` writes local `#N` dependencies and omits epic
  tracking, `Published` status, and label lookup.
- Shared-block hash scan showed 4 `Resume Rule` variants across 9
  skills and only `ship` and `maintain` clearing `resume.md`.

## Confirmed Decisions

- Run Waves 1 through 4 on branch `release/v7` to open one PR into
  `main` and publish formal `v7.0.0` release notes on GitHub.
- Keep Wave 1 focused on workflow blockers plus the full `Resume Rule`
  overhaul so the shared block is synced once.
- Keep `roadmap`'s tracker-agnostic restructure in Wave 2.
