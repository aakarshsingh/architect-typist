# Plan: v7 wave 2 contract gaps and wave 1 follow-ups

**Status:** Frozen, approved by the architect on 2026-12-15.

## Objective

Close all Wave 2 cross-skill `.state/` contract gaps, fold in the
five confirmed Wave 1 review follow-ups, and sync `README.md`,
`docs/cheatsheet.md`, and `.state/conventions.md` for Wave 2
contract changes.

## Edits

1. **Wave 1 review follow-ups (folded)**
   - `skills/roadmap/SKILL.md`: note in Step 3 that saving a quick
     estimate to `.state/roadmap.md` writes `**Status:** Estimate`.
   - `skills/init/SKILL.md` (`:125`) and `skills/orient/SKILL.md`
     (`:161`): ignore `roadmap.md` when `Status` is `Published`,
     `Local`, or `Estimate`.
   - `skills/ship/SKILL.md` (`:135`): change `Delete .state/resume.md
     if present.` to `Delete .state/resume.md if owned by this
     workflow.`
   - `skills/pivot/SKILL.md` (`:116`): add `No change, reset to
     Pending` to the `Active / Failed` impact row.
   - `skills/orient/SKILL.md` (`:85-87`): split merge, rebase, or
     cherry-pick in progress into its own exception bullet.
   - `skills/execute/SKILL.md` (`:155`): wrap line 155 so it stays at
     or under 72 UTF-8 bytes.

2. **`triage` Mode 2 (Repo risk scan)**
   - `skills/triage/SKILL.md`: update `Outcome Contract` to cover
     both modes, add Mode 2 branches to Steps 3-5 ranking top
     client-impacting risks by severity and likelihood with
     `file:line` evidence and smallest verification check, and add a
     concise risk-report template.

3. **Test-strategy handoff (`design` → `plan` → `execute`)**
   - `skills/plan/SKILL.md`: make Phase 0 required for `new harness`
     and optional for `extend existing` when setup or fixtures are
     needed; instruct keeping only the matching Self-Audit line
     (`Testing approved` or `Testing skipped`) in Step 4.
   - `skills/execute/SKILL.md`: map `design`'s three labels
     explicitly (`new harness` and `extend existing` → Testing
     approved; `no testing` → Testing skipped) and exempt Phase 0
     test-setup from failing-test-first TDD.

4. **`ship` diff scope and `execution_plan.md` sync**
   - `skills/execute/SKILL.md`: update `Phase Summary` on every
     transition (`Active`, `Failed`, `Completed`) and tick verified
     `Verification` and phase `Definition of Done` checkboxes in
     Steps 4-6.
   - `skills/ship/SKILL.md`: check `Verification` and phase
     `Definition of Done` boxes in Step 1; in Step 4, specify
     diffing working tree plus staged index against merge base plus
     untracked files, or against `HEAD` on the base branch.

5. **`pivot` approval-before-write and Amend Phase template**
   - `skills/pivot/SKILL.md`: in Steps 3-4, present proposed edits to
     `requirements.md` and `architecture_decisions.md` before writing
     to match Outcome Contract `:51-52`; in Step 5, align the Amend
     Phase template with `plan` using all four Completion Record
     bullets, `create | modify | delete` targets, `Phase [N]A`/`[N]B`
     suffixing, and `Amend: [Original Phase Name]` without ` - `.

6. **`init` rebuild gate, runnable commands, and Step 5 handoff**
   - `skills/init/SKILL.md`: in Step 2, report missing
     `conventions.md` and ask before rebuilding, then jump to Step 3;
     in Step 3, capture exact runnable build, test, lint, and
     quick-check commands plus commit message format; in Step 5,
     exempt `Field Notes` on fresh repos with `None yet.` and end
     with `STOP and recommend scope, or fast for small tasks.`

7. **Silent `.state/` overwrite guards and pre-draft `plan` routing**
   - `skills/scope/SKILL.md`, `skills/design/SKILL.md`,
     `skills/plan/SKILL.md`: on entry, check for existing live target
     or downstream planning files and ask before overwriting.
   - `skills/plan/SKILL.md` (`:59`): route design changes back to
     `design` before `execution_plan.md` exists, and to `pivot` once
     a plan exists.

8. **`orient` `INIT-REQUIRED` trigger and `conventions.md only`**
   - `skills/orient/SKILL.md`: define the exact trigger for
     `Context Status: INIT-REQUIRED` in Step 2 (when `.state/` or
     `conventions.md` is missing and `init` cannot finish in the same
     turn).
   - `skills/orient/SKILL.md` and `skills/init/SKILL.md`: ignore
     `learning.md`, `archive/`, and closed dated
     `maintain/<YYYY-MM-DD>-<slug>/` subfolders when testing for a
     clean `conventions.md only` workspace.

9. **`roadmap` tracker-agnostic publishing**
   - `skills/roadmap/SKILL.md`: make `.state/roadmap.md` plus
     paste-ready issue bodies first-class at Step 6 approval, with
     `gh` / GitHub Issues as an optional Step 7 publish step; add
     `**Status:** Local` for runs skipping GitHub.
   - `.state/conventions.md` (`:89-90`): update the `roadmap` `gh`
     note to reflect optional GitHub publishing.

10. **`defend` fresh-session fallback**
    - `skills/defend/SKILL.md`: in Hard Rules and Step 2, add a
      fallback when raw verification output is absent from a fresh
      session (read test files and diff directly, state raw output
      was not observed, or ask before running read-only tests) plus a
      1-line note for `no testing` projects.

11. **Sync `.state/learning.md` template across all four skills**
    - `skills/practice/SKILL.md`, `skills/challenge/SKILL.md`,
      `skills/defend/SKILL.md`, `skills/orient/SKILL.md`: bring the
      inlined `learning.md` template into verbatim sync across all
      four skills and specify exact Journal column formats
      (`YYYY-MM-DD`, bare skill name, `ran | skipped`).

12. **Wave 2 doc sync (`README.md`, `docs/cheatsheet.md`)**
    - `README.md`: update `roadmap` and `triage` rows and FAQ lines
      (`:289-290`, `:406`, `:533-534`, `:649-650`) to reflect
      tracker-agnostic `roadmap` and `triage` Mode 2.
    - `docs/cheatsheet.md`: update `roadmap` and `triage` rows
      (`:51-52`, `:102`, `:172`) to match Wave 2 contracts without
      adding install steps.

## Risk

Medium. Touches 13 skills plus `README.md`, `docs/cheatsheet.md`,
and `.state/conventions.md`. Mitigated by running shared-block hash
checks (`Output Style`, `Question Rule`, `Git Sync Rule`, `Resume
Rule`, and `learning.md` template), byte-based 72-column line checks,
em-dash checks, and `agy plugin validate --strict` in Step 7.

## Coherence Surfaces

- `learning.md` template verbatim identical across `practice`,
  `challenge`, `defend`, and `orient`.
- `roadmap.md` statuses (`Draft`, `Approved`, `Published`, `Local`,
  `Estimate`) handled consistently across `roadmap`, `init`, and
  `orient`.
- Test-strategy labels and `execution_plan.md` checkboxes aligned
  across `design`, `plan`, `execute`, `pivot`, and `ship`.
- Existing verbatim shared blocks remain unchanged and identical.

## Out of Scope

- Wave 3 polish (`Reference Format` IDE update, remaining 1-line
  safety guardrails, frontmatter disambiguators, bare code fences,
  remaining `cheatsheet.md` polish).
- Wave 4 `docs/tech-talk/` sync, `7.0.0` version bump, PR, and
  GitHub release.
