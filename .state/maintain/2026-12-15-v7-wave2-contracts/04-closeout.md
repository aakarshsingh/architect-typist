# Closeout: v7 wave 2 contract gaps and wave 1 follow-ups

- **Status:** Complete, ready for commit approval.
- **Date:** 2026-12-15
- **Branch:** `release/v7`
- **Archive:** `.state/maintain/2026-12-15-v7-wave2-contracts/`

## Touched Skills

- `skills/triage/SKILL.md`
- `skills/design/SKILL.md`
- `skills/plan/SKILL.md`
- `skills/execute/SKILL.md`
- `skills/ship/SKILL.md`
- `skills/pivot/SKILL.md`
- `skills/init/SKILL.md`
- `skills/scope/SKILL.md`
- `skills/orient/SKILL.md`
- `skills/roadmap/SKILL.md`
- `skills/defend/SKILL.md`
- `skills/challenge/SKILL.md`
- `skills/practice/SKILL.md`

## Docs and Memory

- `README.md`: updated `roadmap` and `triage` tables, `.state/` row,
  and FAQ for tracker-agnostic `roadmap` and `triage` Mode 2.
- `docs/cheatsheet.md`: updated `roadmap` and `triage` rows,
  `roadmap.md` entry, and Quick Decision Guide.
- `.state/conventions.md`: updated `roadmap` `gh` note to reflect
  optional GitHub publishing, staying at 152 lines under the 200-line
  cap.
- `.state/maintain/2026-12-15-v7-wave2-contracts/`: archived
  `01-intake.md`, `02-plan.md`, `03-run-log.md`, and `04-closeout.md`.

## Key Fixes

- Folded all five confirmed Wave 1 review follow-ups: `Status:
  Estimate` marker on saved quick estimates, workflow-scoped
  `resume.md` deletion in `ship`, retry-unchanged option in `pivot`,
  separate in-progress git bullet in `orient`, and byte-length wrap
  in `execute`.
- Added `triage` Mode 2 risk-ranking process and report template.
- Aligned test-strategy Phase 0, Self-Audit selection, label mapping,
  `Phase Summary` transitions, `Verification` and phase DoD ticking,
  and `ship` Step 4 diff scope across `design`, `plan`, `execute`,
  and `ship`.
- Enforced approval-before-write and full `plan` template parity in
  `pivot`, added rebuild gate, runnable commands, and handoff to
  `init`, added live-state overwrite guards across `scope`, `design`,
  and `plan`, and fixed pre-draft `plan` routing.
- Added exact `INIT-REQUIRED` trigger and clean-workspace exemptions
  in `orient` and `init`, made `roadmap` local-first at Step 6 with
  optional `gh` publishing, added `defend` fresh-session fallback,
  and synced the `learning.md` template verbatim across all four
  skills.

## Residual Risks

- Wave 3 polish (`Reference Format` IDE update, remaining 1-line
  safety guardrails, frontmatter disambiguators, bare code fences,
  remaining `cheatsheet.md` polish) and Wave 4 (`docs/tech-talk/`
  sync, `7.0.0` version bump, PR, and GitHub release) remain on
  `release/v7`.
- Local installed Antigravity plugin snapshot will need reinstalling
  after all waves finish.

## Recommended Commit Message

```text
chore: fix v7 wave 2 cross-skill contracts and wave 1 follow-ups

- Fold Wave 1 review fixes for roadmap Estimate status, ship resume cleanup, pivot retry option, orient git exception, and execute line length
- Add triage Mode 2 repo risk scan process and report template
- Align test strategy, Phase Summary, Verification/DoD ticks, and diff scope across design, plan, execute, and ship
- Enforce pivot approval-before-write, Amend Phase template parity, init rebuild/command capture, and live-state overwrite guards
- Make roadmap local-first with optional gh publish, add defend fresh-session fallback, sync learning.md verbatim, and update README and cheatsheet
```
