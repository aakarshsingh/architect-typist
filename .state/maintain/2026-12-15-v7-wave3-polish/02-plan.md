# Plan: v7 wave 3 polish, reference format, and doc sync

**Status:** Frozen, approved by the architect on 2026-12-15.

## Objective

Complete Wave 3 model-agnostic polish, update `## Reference Format`
verbatim across all 9 skills for IDE and monorepo hosts, add sibling
frontmatter disambiguators, clean up formatting and bare code fences,
and finish syncing `docs/cheatsheet.md` and `.state/conventions.md`.

## Edits

1. **`Reference Format` update across 9 skills and `conventions.md`**
   - `skills/{ask,challenge,defend,explain,practice,review,roadmap,ship,triage}/SKILL.md`:
     update `## Reference Format` verbatim to keep short
     `name.ext:line` for plain terminals and allow repo-relative paths
     when the host UI renders clickable links or when a basename is
     ambiguous in monorepos. Preserve `roadmap`'s labeled exception
     for issue bodies.
   - `.state/conventions.md` (`:152-154`): update the `Code refs`
     Field Note to match.

2. **Targeted model-agnostic safety and guardrail fixes**
   - `skills/execute/SKILL.md`: exempt `.state/conventions.md` and
     `.state/resume.md` in Hard Rules and Pre-Flight; rewrite Step 1
     phase selection as an explicit 1→2→3 ordered check; scope Step 8
     extra-files prompt to tool-generated side effects.
   - `skills/ship/SKILL.md`: add `Plan Status is Approved` check to
     Step 1 and an explicit `No code changes` Hard Rule.
   - `skills/plan/SKILL.md` and `skills/pivot/SKILL.md`: copy
     `design`'s explicit-approval wording into approval steps; add a
     DoD-coverage check to `plan` Step 3; rephrase `plan`'s skipped
     testing Self-Audit checkbox to `Build/lint passes clean, or the
     manual checks pass when there's no tooling` so docs-only repos
     can tick it honestly.
   - `skills/fast/SKILL.md`: warn and ask on entry if an active
     `execution_plan.md` or dirty worktree exists; allow manual
     checks in FP-1; read `conventions.md` in SP-1.
   - `skills/review/SKILL.md`: match the most recently `Completed`
     phase when no phase is `Active`; add severity-to-verdict
     mapping; gate Step 5 on `conventions.md` existing and the
     200-line cap.
   - `skills/scope/SKILL.md`: add `## Open Questions` to the
     `requirements.md` template.
   - `skills/triage/SKILL.md`: separate running existing tests from
     strictly read-only inspection; allow 1 dominant theory when
     directly proven by evidence, naming what was ruled out.
   - `skills/ask/SKILL.md`: broaden read-only git allowlist to
     include `git diff`, `git status`, and `git branch`.
   - `skills/challenge/SKILL.md` and `skills/defend/SKILL.md`: ask
     how it felt before appending the Journal row.
   - `skills/challenge/SKILL.md` and `skills/practice/SKILL.md`: add
     offline/no-web fallback (`from training knowledge, not live
     docs`, never invent official links) and qualify persistent user
     memory (`if your tool supports it`).
   - `skills/forge/SKILL.md`: add verbatim `## Question Rule` to
     `forge` itself (and add `forge` to `conventions.md:60-61`), add
     `## Reference Format` to the shared-block list inside `Repo Skill
     Shape` at `:94`, and qualify `"Cut rules the model already
     follows by default"` at `:107` so safety gates stay intact for
     weaker models.

3. **Frontmatter trigger disambiguation (`description`)**
   - `skills/orient/SKILL.md`: add `"Use when ..."` clause and
     disambiguate from `init` and `explain`.
   - `skills/explain/SKILL.md`: add `"Not for quick targeted lookups;
     use ask. Not for learning concepts by doing; use practice."`
   - `skills/ask/SKILL.md`: add `"Not for a guided walkthrough; use
     explain."`
   - `skills/triage/SKILL.md`: add `"Not for general code review; use
     review."`
   - `skills/roadmap/SKILL.md`: add `"Not for scoping or phasing a
     single feature; use scope or plan."`

4. **Style, bare code fences, and doc sync**
   - Wrap `skills/forge/SKILL.md:31` under 72 UTF-8 bytes.
   - Add language tags (`text` or `gitignore`) to the 10 bare
     opening code fences across `artifacts`, `design`, `execute`,
     `fast`, `init`, `roadmap`, and `ship`.
   - Sync `docs/cheatsheet.md`: note built-in command collisions,
     add `seen=` to `challenge`, list `execute` and `pivot` on
     `execution_plan.md`, clarify `resume.md` writers, add
     `"consecutive"` to 3-Strike, add the 3rd deep-pivot trigger, and
     add critical thinking skills to the Quick Decision Guide.
   - Sync `.state/conventions.md`: update `:90-91` so `"if your tool
     supports it"` applies to subagent hints only (parallel-read hints
     degrade cleanly to sequential reads), and add `forge` to
     `Question Rule` at `:60-61`.

## Risk

Low. Narrow, self-contained edits across polish and documentation
surfaces. Mitigated by full shared-block hash verification (including
the updated 9-skill `Reference Format`), 72 UTF-8 byte line checks,
bare-fence check, em-dash check, and `agy plugin validate --strict`.

## Coherence Surfaces

- `## Reference Format`: verbatim identical across all 9 skills,
  preserving `roadmap`'s labeled exception.
- Existing verbatim blocks (`Output Style`, `Question Rule`,
  `Git Sync Rule`, `Resume Rule`, `learning.md` template) stay
  untouched and identical.
- `docs/cheatsheet.md` and `.state/conventions.md` match all Wave 1-3
  contracts.

## Out of Scope

- Wave 4: `docs/tech-talk/` update for v7, bumping `version` to
  `7.0.0` in both plugin manifests, PR from `release/v7` to `main`,
  and GitHub Release creation.
- Archiving `.state/critical-thinking-plan.md` from `.state/` root
  (can be done with Wave 4 housekeeping if desired).
