# Run Log: v7 wave 3 polish, reference format, and doc sync

Entries are newest first.

## 2026-12-15: Step 7 full coherence verification

- Verified all six shared blocks verbatim across all 20 skills:
  `Output Style` (20/20), `Question Rule` (8/8 including `forge`),
  `Git Sync Rule` (3/3), `Resume Rule` (9/9), `Reference Format`
  (9/9), and `learning.md` template (4/4).
- Verified zero lines over 72 UTF-8 bytes, zero em-dashes, zero
  spaced dashes, and zero bare opening code fences across all 20
  skills.
- Verified zero em-dashes in `README.md` and `docs/cheatsheet.md`,
  and `.state/conventions.md` at 160 lines under the 200-line cap.
- Validated repo plugin with `agy plugin validate --strict`.

## 2026-12-15: Step 6 Batch C and doc sync

- Updated `skills/ship/SKILL.md`: added `No code changes` Hard Rule,
  `Plan Status is Approved` check in Step 1, updated `Reference
  Format`, and tagged two bare code fences.
- Updated `skills/forge/SKILL.md`: wrapped line 31 under 72 bytes,
  added verbatim `## Question Rule`, added `## Reference Format` to
  `Repo Skill Shape` at `:94`, and qualified rule cutting at `:107`
  for smaller models.
- Updated `skills/orient/SKILL.md`: added `"Use when ..."` and
  sibling disambiguator to frontmatter description.
- Tagged remaining bare code fences in `skills/artifacts/SKILL.md`,
  `skills/design/SKILL.md`, and `skills/init/SKILL.md`.
- Updated `skills/challenge/SKILL.md`: added offline/memory
  fallbacks, updated `Reference Format`, and swapped `Felt` before
  appending the Journal row.
- Updated `docs/cheatsheet.md` and `.state/conventions.md` for
  `Question Rule` (`forge`), subagent-only qualifier convention,
  `Code refs` Field Note, built-in collisions, `seen=`,
  `execution_plan.md`/`resume.md` writers, `"consecutive"` on
  3-Strike, 3rd deep-pivot trigger, and critical thinking in the
  Quick Decision Guide.

## 2026-12-15: Step 6 Batches A and B

- Froze `01-intake.md` and `02-plan.md` with architect decisions on
  `forge` `Question Rule`, subagent-only qualifiers, and `plan`'s
  no-tooling Self-Audit checkbox.
- Updated `execute`, `plan`, `pivot`, `fast`, `review`, and `scope`
  with targeted guardrails, explicit approval wording, DoD coverage,
  no-tooling Self-Audit wording, verdict mapping, completed-phase
  review targeting, and `Open Questions`.
- Updated `triage`, `ask`, `defend`, `practice`, `explain`, and
  `roadmap` with updated `Reference Format`, sibling description
  disambiguators, broader read-only git allowlist, single-cause
  theory allowance, test side-effect distinction, offline/memory
  fallbacks, `Felt` ordering, and code fence tags.
