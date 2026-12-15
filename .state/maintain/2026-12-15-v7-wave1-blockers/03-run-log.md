# Run Log: v7 wave 1 workflow blockers

Entries are newest first.

## 2026-12-15: Step 7 coherence verification

- Verified `Git Sync Rule` core block hash identical (`2c198f42`)
  across `init`, `orient`, and `maintain`.
- Verified `Resume Rule` core block hash identical (`5e9056f2`)
  across all 9 skills, with labeled additions only in `execute` and
  `maintain`, matching `.state/conventions.md`.
- Verified `Output Style` (20/20) and `Question Rule` (7/7) remain
  verbatim identical.
- Verified zero em-dashes and zero lines over 72 columns across all
  12 touched skills.
- Verified `.state/conventions.md` at 152 lines under the 200-line
  cap.
- Validated repo plugin with `agy plugin validate --strict`.

## 2026-12-15: Step 6 Batch B and conventions update

- Updated `skills/execute/SKILL.md`: added `Manual:` check handling
  and no-tooling fallback in Hard Rules, Pre-Flight, Implement, and
  Verify; added non-git fallbacks in Pre-Flight and Stage; reframed
  observable triggers at lines 33-34 and Step 2; synced `Resume Rule`
  with `Execute addition`.
- Updated `skills/ship/SKILL.md`: added no-tooling fallback in Step 3
  and non-git fallbacks in Steps 4 and 6; synced `Resume Rule`.
- Updated `skills/pivot/SKILL.md`: added `Active` and `Failed` phase
  classification, partial worktree-edit confirmation, and reset-to-
  Pending resequencing; synced `Resume Rule`.
- Updated `skills/roadmap/SKILL.md`: added Step 2 label and milestone
  lookup, Step 6 `**Epic:**` field, Step 7 epic recording, real
  GitHub dependency rewriting, angle-bracket placeholders, and
  `**Status:** Published`; synced `Resume Rule`.
- Updated `skills/fast/SKILL.md` and `skills/review/SKILL.md`: added
  1-line non-git fallbacks.
- Updated `.state/conventions.md`: updated `Resume Rule` skill-line
  exceptions to `execute` and `maintain`.

## 2026-12-15: Step 6 Batch A shared blocks and callers

- Froze `01-intake.md` and `02-plan.md` after architect approval.
- Updated `skills/init/SKILL.md`, `skills/orient/SKILL.md`, and
  `skills/maintain/SKILL.md` with the new verbatim `Git Sync Rule`
  and aligned `orient` exceptions with its Outcome Contract.
- Updated `init` and `orient` to ignore `roadmap.md` when `Status` is
  `Published` or when it holds a quick estimate only.
- Synced the new verbatim `Resume Rule` across `init`, `maintain`,
  `scope`, `design`, and `plan`, with `Maintain addition` appended.
