# Run Log: v7 wave 2 contract gaps and wave 1 follow-ups

Entries are newest first.

## 2026-12-15: Pre-commit review fixes

- `skills/orient/SKILL.md`: excluded closed dated `maintain/`
  subfolders from Context Priorities and Step 2 reads, checking only
  `maintain/01-intake.md` in root.
- `skills/execute/SKILL.md`: restricted Step 1 reads to the five
  core pipeline files instead of all `.state/` files.
- `.state/conventions.md`: defined "Live `.state/`" and documented
  that closed campaigns under `.state/maintain/<YYYY-MM-DD>-<slug>/`
  are skipped by routine runs, remain readable when investigating
  prior decisions or regressions, and must promote durable lessons to
  Field Notes before closeout.
- `skills/plan/SKILL.md`: exempted resuming `plan`'s own `Draft` via
  `resume.md` from the overwrite STOP, and moved the Test Strategy
  checkbox instruction above the template block with plain checkboxes.
- `skills/roadmap/SKILL.md`: set `**Status:** Local` on Step 7 `gh`
  fallback and updated frontmatter `description` for optional GitHub
  publishing.
- `skills/ship/SKILL.md`: updated base-branch Step 4 diff to start
  from the commit before Phase 1 when earlier phases were committed.
- `skills/triage/SKILL.md`: unified Mode 2 risk rating into one
  combined `Risk level` field matching the report template tags.
- `README.md`: wrapped FAQ line 649 near 70 columns.

## 2026-12-15: Step 7 coherence verification

- Verified `Git Sync Rule` core hash (`2c198f42`), `Resume Rule` core
  hash (`5e9056f2`), `learning.md` template hash (`c986e89e`) across
  all 4 skills, `Output Style` (20/20), and `Question Rule` (7/7).
- Caught and wrapped `ship:123` from 73 UTF-8 bytes to under 72
  bytes; re-verified zero lines over 72 UTF-8 bytes, zero em-dashes,
  and zero spaced dashes across all 13 touched skills and docs.
- Verified `.state/conventions.md` at 152 lines under the 200-line
  cap.
- Validated repo plugin with `agy plugin validate --strict`.

## 2026-12-15: Step 6 Batch B skills and docs

- Updated `skills/init/SKILL.md`: added Step 2 rebuild confirmation
  and routing, Step 3 runnable commands and commit conventions,
  Step 5 `Field Notes` exemption and handoff, and ignored
  `learning.md`, `archive/`, closed dated `maintain/` subfolders,
  and `roadmap.md` statuses `Published`, `Local`, or `Estimate`.
- Updated `skills/scope/SKILL.md`: added live-state overwrite guard.
- Updated `skills/orient/SKILL.md`: separated in-progress git
  operations into their own exception bullet, added exact
  `INIT-REQUIRED` trigger in Step 2, and ignored `learning.md`,
  `archive/`, closed dated `maintain/` subfolders, and finalized
  `roadmap.md` statuses in Step 3.
- Updated `skills/roadmap/SKILL.md`: added `**Status:** Estimate` for
  saved quick estimates, made `.state/roadmap.md` plus paste-ready
  issues first-class at Step 6 with `**Status:** Local`, and made
  Step 7 optional GitHub publishing via `gh`.
- Updated `skills/defend/SKILL.md`, `skills/challenge/SKILL.md`, and
  `skills/practice/SKILL.md`: added `defend` fresh-session fallback
  and `no testing` note, synced the `learning.md` template verbatim
  with `orient`, and documented Journal column formats.
- Updated `README.md`, `docs/cheatsheet.md`, and
  `.state/conventions.md` to match Wave 2 contract changes.

## 2026-12-15: Step 6 Batch A pipeline and triage skills

- Froze `01-intake.md` and `02-plan.md` after architect approval.
- Updated `skills/triage/SKILL.md`: added Mode 2 repo risk scan
  branches and report template across Outcome Contract and Steps 3-5.
- Updated `skills/design/SKILL.md` and `skills/plan/SKILL.md`: added
  live-state overwrite guards, pre-draft `plan:59` routing to
  `design`, optional Phase 0 for `extend existing`, and single-line
  Test Strategy Self-Audit selection.
- Updated `skills/execute/SKILL.md`: mapped `design` test-strategy
  labels, exempted Phase 0 from failing-test-first TDD, synced
  `Phase Summary` on `Active` and `Failed`, ticked `Verification` and
  phase `Definition of Done` boxes, and wrapped `:155` under 72
  UTF-8 bytes.
- Updated `skills/ship/SKILL.md`: verified `Verification` and phase
  `Definition of Done` ticks in Step 1, specified working-tree plus
  index diff against merge base plus untracked files in Step 4, and
  aligned Step 5 `resume.md` deletion with `Resume Rule`.
- Updated `skills/pivot/SKILL.md`: added `No change, reset to
  Pending` for `Active`/`Failed`, required approval before writing in
  Steps 3-4, and aligned Step 5 Amend Phase template with `plan`.
