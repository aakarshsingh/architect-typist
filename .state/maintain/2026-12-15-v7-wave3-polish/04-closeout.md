# Closeout: v7 wave 3 polish, reference format, and doc sync

- **Status:** Complete, ready for commit approval.
- **Date:** 2026-12-15
- **Branch:** `release/v7`
- **Archive:** `.state/maintain/2026-12-15-v7-wave3-polish/`

## Touched Skills

- `skills/artifacts/SKILL.md`
- `skills/ask/SKILL.md`
- `skills/challenge/SKILL.md`
- `skills/defend/SKILL.md`
- `skills/design/SKILL.md`
- `skills/execute/SKILL.md`
- `skills/explain/SKILL.md`
- `skills/fast/SKILL.md`
- `skills/forge/SKILL.md`
- `skills/init/SKILL.md`
- `skills/orient/SKILL.md`
- `skills/pivot/SKILL.md`
- `skills/plan/SKILL.md`
- `skills/practice/SKILL.md`
- `skills/review/SKILL.md`
- `skills/roadmap/SKILL.md`
- `skills/scope/SKILL.md`
- `skills/ship/SKILL.md`
- `skills/triage/SKILL.md`

## Docs and Memory

- `docs/cheatsheet.md`: synced built-in command collisions,
  `challenge` `seen=`, `execution_plan.md` and `resume.md` writers,
  `"consecutive"` on 3-Strike, 3rd deep-pivot trigger, and critical
  thinking skills in Quick Decision Guide.
- `.state/conventions.md`: added `forge` to `Question Rule`,
  narrowed `"if your tool supports it"` to subagent hints only, and
  updated `Code refs` Field Note for IDE and monorepo hosts, standing
  at 160 lines under the 200-line cap.
- `.state/maintain/2026-12-15-v7-wave3-polish/`: archived
  `01-intake.md`, `02-plan.md`, `03-run-log.md`, and `04-closeout.md`.

## Key Fixes

- Updated `## Reference Format` verbatim across all 9 skills to keep
  short `name.ext:line` in plain terminals and allow repo-relative
  paths for clickable IDE hosts and ambiguous monorepo basenames.
- Added targeted model-agnostic guardrails across `execute`, `ship`,
  `plan`, `pivot`, `fast`, `review`, `scope`, `triage`, `ask`,
  `challenge`, `defend`, `practice`, and `forge`, including `plan`'s
  no-tooling Self-Audit checkbox wording and `forge`'s verbatim
  `## Question Rule`.
- Added frontmatter trigger and sibling disambiguators to `orient`,
  `explain`, `ask`, `triage`, and `roadmap`.
- Eliminated the last over-72-byte prose line (`forge:31`) and all
  10 bare opening code fences across the skill suite.

## Residual Risks

- Wave 4 remains on `release/v7`: `docs/tech-talk/` v7 alignment,
  bumping plugin versions to `7.0.0`, archiving
  `.state/critical-thinking-plan.md`, opening the PR into `main`,
  tagging `v7.0.0`, publishing GitHub release notes, and refreshing
  the local Antigravity plugin install.

## Recommended Commit Message

```text
chore: complete v7 wave 3 polish, reference format, and doc sync

- Update Reference Format verbatim across 9 skills for IDE clickable links and monorepo basenames
- Add model-agnostic guardrails across core, utility, and critical thinking skills
- Add verbatim Question Rule and Reference Format listing to forge, plus no-tooling Self-Audit wording in plan
- Disambiguate frontmatter descriptions, tag bare code fences, wrap forge:31, and sync cheatsheet and conventions
```
