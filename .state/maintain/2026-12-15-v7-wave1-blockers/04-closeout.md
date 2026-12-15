# Closeout: v7 wave 1 workflow blockers

- **Status:** Complete, ready for commit approval.
- **Date:** 2026-12-15
- **Branch:** `release/v7`
- **Archive:** `.state/maintain/2026-12-15-v7-wave1-blockers/`

## Touched Skills

- `skills/execute/SKILL.md`
- `skills/ship/SKILL.md`
- `skills/init/SKILL.md`
- `skills/orient/SKILL.md`
- `skills/maintain/SKILL.md`
- `skills/fast/SKILL.md`
- `skills/review/SKILL.md`
- `skills/pivot/SKILL.md`
- `skills/roadmap/SKILL.md`
- `skills/scope/SKILL.md`
- `skills/design/SKILL.md`
- `skills/plan/SKILL.md`

## Docs and Memory

- `.state/conventions.md`: updated `Resume Rule` exception list to
  `execute` and `maintain`, keeping the prior local `.state/ doc
  links` Field Note intact.
- `.state/maintain/2026-12-15-v7-wave1-blockers/`: archived
  `01-intake.md`, `02-plan.md`, `03-run-log.md`, and `04-closeout.md`.

## Key Fixes

- Added `Manual:` verification handling and no-tooling fallbacks to
  `execute` and `ship` so repos without automated build, test, or
  lint pipelines can run the workflow cleanly.
- Updated verbatim `Git Sync Rule` across `init`, `orient`, and
  `maintain` for non-git, local-only, detached HEAD, unborn HEAD, and
  no-upstream repos, aligned `orient` exceptions with its Outcome
  Contract, and added 1-line non-git fallbacks to `execute`, `ship`,
  `fast`, and `review`.
- Added `Active` and `Failed` phase classification, partial worktree
  edit confirmation, and reset-to-Pending resequencing to `pivot`.
- Fixed `roadmap` Step 2 label/milestone lookup, Step 6 `**Epic:**`
  tracking, Step 7 real GitHub dependency rewriting, angle-bracket
  placeholders, and `**Status:** Published`, and aligned `init` and
  `orient` to ignore published or quick-estimate `roadmap.md` files.
- Overhauled `Resume Rule` verbatim across all 9 skills with
  observable pause triggers and delete-on-completion, reframed
  `execute:33-34` and `execute:157-158`, and aligned
  `.state/conventions.md`.

## Residual Risks

- Installed local Antigravity plugin copy under
  `~/.gemini/config/plugins/architect-typist/` is a snapshot and will
  need reinstalling once Waves 1 through 4 finish.
- Wave 2 contract changes, Wave 3 polish and doc sync, and Wave 4
  formal `v7.0.0` release remain on `release/v7`.

## Recommended Commit Message

```text
chore: fix v7 wave 1 workflow blockers across core skills

- Add Manual check handling and no-tooling fallbacks to execute and ship
- Guard Git Sync Rule against non-git, local-only, and no-upstream repos
- Handle Active and Failed phases and partial worktree edits in pivot
- Rewrite local dependencies to GitHub issue numbers and track Epic and Published status in roadmap
- Unify Resume Rule verbatim across all 9 skills with observable triggers and delete-on-completion
```
