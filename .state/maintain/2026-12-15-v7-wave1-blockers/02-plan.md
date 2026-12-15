# Plan: v7 wave 1 workflow blockers

**Status:** Frozen, approved by the architect on 2026-12-15.

## Objective

Fix the five Wave 1 workflow blockers across the affected skills and
re-sync the shared `Git Sync Rule` and `Resume Rule` blocks verbatim
on branch `release/v7`.

## Edits

1. **`execute` and `ship`: `Manual:` checks and no-tooling fallback**
   - `skills/execute/SKILL.md`:
     - Hard Rules (`:72-74`): cover both automated commands and
       `Manual:` checks.
     - Step 2 (`:151-153`) and Step 3 (`:171-173`): add fallback when
       `conventions.md` lists no build, test, or lint commands.
     - Step 4 (`:175-178`): run automated verification commands with
       output; for `Manual:` checks, inspect directly if observable
       in files, otherwise present the check and expected outcome and
       STOP for architect confirmation.
   - `skills/ship/SKILL.md`:
     - Step 3 (`:109-111`): add fallback when `conventions.md` has no
       build, test, or lint pipeline.

2. **`Git Sync Rule` and non-git fallbacks**
   - `skills/init/SKILL.md`, `skills/orient/SKILL.md`,
     `skills/maintain/SKILL.md`:
     - Update the verbatim shared `## Git Sync Rule` block to handle
       non-git directories (note and skip) and repos with no remote,
       no upstream branch, detached HEAD, or unborn HEAD (note
       local-only state and skip fetch and pull).
     - In `orient` exceptions (`:79-83`), align with `Outcome Contract`
       (`:48-49`) so divergence, failed fast-forward, or in-progress
       git operations are reported as local context instead of STOP.
   - `skills/execute/SKILL.md`, `skills/ship/SKILL.md`,
     `skills/fast/SKILL.md`, `skills/review/SKILL.md`:
     - Add a 1-line non-git fallback in each skill's worktree, diff,
       branch, or staging step.

3. **`pivot`: `Active`/`Failed` phases and partial worktree edits**
   - `skills/pivot/SKILL.md`:
     - Step 2 (`:108-115`): add `Active` and `Failed` rows to the
       classification table, preserve the divergence or failure note,
       and ask whether to keep or revert partial worktree edits.
     - Step 7 (`:173-180`): explicitly reset redesigned `Active` and
       `Failed` phases to `Pending` in dependency order.

4. **`roadmap` blockers and caller alignment (`init`, `orient`)**
   - `skills/roadmap/SKILL.md`:
     - Step 2 (`:148-149`): fetch existing labels and milestones when
       `gh` is available so Hard Rule `:77-78` is enforceable.
     - Step 6 (`:228-235`): add `**Epic:** [none | #N]` to the
       template.
     - Step 7 (`:255-272`): record created epic number in `**Epic:**`;
       rewrite local `#1`/`#2` dependencies in issue bodies to real
       GitHub `#numbers` before `gh issue create`; replace `{epic}`,
       `{id}`, and `{number}` with `<epic>`, `<id>`, and `<number>`
       while keeping literal `{owner}/{repo}` and wrapping within 72
       columns; set `**Status:** Published` after step 6.
   - `skills/init/SKILL.md` (`:119`) and `skills/orient/SKILL.md`
     (`:157`): ignore `roadmap.md` when `Status` is `Published` or
     when it holds a quick estimate only.

5. **`Resume Rule` overhaul across all 9 skills and `conventions.md`**
   - `skills/init/SKILL.md`, `skills/scope/SKILL.md`,
     `skills/design/SKILL.md`, `skills/plan/SKILL.md`,
     `skills/execute/SKILL.md`, `skills/pivot/SKILL.md`,
     `skills/roadmap/SKILL.md`, `skills/ship/SKILL.md`,
     `skills/maintain/SKILL.md`:
     - Replace the shared block verbatim with observable pause
       triggers (architect asks to pause, tool warns of a context
       limit, or remaining work exceeds one focused pass) plus a
       second paragraph: `Outcome complete → delete .state/resume.md
       if owned by this skill.`
     - Append skill-specific extra lines only after the verbatim
       block: `execute` adds phase-number requirement; `maintain`
       keeps `.state/maintain/ is authoritative, not the resume file.`
     - Reframe session-length triggers at `execute:33-34` and
       `execute:157-158` to match observable triggers.
   - `.state/conventions.md` (`:62-63`): list `execute` and
     `maintain` as the skills with an extra line on `Resume Rule`.

## Risk

Medium. Touches 12 skills across two verbatim shared blocks
(`Git Sync Rule` and `Resume Rule`). Mitigated by running automated
shared-block hash, em-dash, and 72-column line-length checks in
Step 7 before reporting READY.

## Coherence Surfaces

- `## Git Sync Rule`: verbatim identical in `init`, `orient`,
  `maintain` before each skill's labeled exception paragraph.
- `## Resume Rule`: verbatim identical in all 9 skills before any
  skill-specific appended line.
- `roadmap.md` `Status: Published` ignored consistently in `init` and
  `orient`.
- `Manual:` verification contract aligned across `plan`, `pivot`,
  `execute`, and `ship`.

## Out of Scope

- Wave 2 contract changes (including `triage` Mode 2, `roadmap`
  tracker-agnostic Step 6/7 redesign, `README.md`/`docs/cheatsheet.md`
  updates for Wave 2 contracts).
- Wave 3 polish, `Reference Format` IDE update, and doc sync.
- Wave 4 `docs/tech-talk/` update, `7.0.0` version bump, PR, and
  GitHub release.
