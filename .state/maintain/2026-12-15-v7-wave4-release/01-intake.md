# Intake: v7 wave 4 release

- **Status:** Frozen, framing confirmed by the architect on
  2026-12-15.
- **Date:** 2026-12-15
- **Branch:** `release/v7` at `d893b4f`, keeping the uncommitted
  `7.0.0` bump in both plugin manifests as this campaign's own change.
- **Input mode:** Direct human conversation, with Wave 4 scope from
  `.state/archive/skill-audit-review/15-dec-agreed-fix-waves.md` and
  the open PR #1 checklist.
- **Targets:** `docs/tech-talk/` walkthrough, `README.md` install
  section, both plugin manifests. No skill files.
- **Related:** PR #1 `release/v7` → `main`. Merge, tag, and GitHub
  release are decided after this commit, not in this campaign.

## Problem

Classification: docs drift. No skill-design or tool failures.

1. `docs/tech-talk/` mocks v6 behavior that the v7 skills changed:
   `Manual:` checks, verification ticks, `resume.md` ownership,
   tool-generated side files, amend template, `ship` Step 1 gates,
   and `roadmap` local-or-publish choice, `Epic:`, and `Published`.
2. `README.md` documents updating for Claude Code but not for
   Antigravity.
3. Manifests read `7.0.0` on disk but `6.0.1` in `HEAD`.

## Evidence

- `04-plan-output.md`: 13 manual checks lack the `Manual:` prefix
  that v7 `execute` Step 4 keys on.
- `06-resume-scenario.md:99-100` and `README.md:192-193` say
  `resume.md` is deleted on ship. v7 Resume Rule deletes it when the
  owning skill's outcome completes.
- `09-pivot-scenario.md:63` uses `Amend - `. v7 `pivot` uses
  `Amend: ` with four Completion Record bullets.
- `11-roadmap-output.md` publishes with no Step 6 choice, no
  `**Epic:**`, and no `**Status:** Published`.
- `agy plugin` has no `update` command. The local Antigravity install
  reports `7.0.0`, so reinstalling from the clone updates in place.

## Decisions

- Targeted edits, not a rewrite, unless a fresh section adds value.
- No "Upgrading to v7" section in `MIGRATING.md`. Make sure update
  commands exist for both Claude Code and Antigravity.
- Commit Wave 4 first. Merge and release are decided afterwards.
