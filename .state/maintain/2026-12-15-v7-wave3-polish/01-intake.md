# Intake: v7 wave 3 polish, reference format, and doc sync

- **Status:** Frozen, approved by the architect on 2026-12-15.
- **Date:** 2026-12-15
- **Branch:** `release/v7` (clean at `2348763`)
- **Input mode:** Mixed input. Agreed Wave 3 items and Resolved
  Architect Decisions 1 and 4 from
  `.state/archive/skill-audit-review/15-dec-agreed-fix-waves.md`,
  plus automated scan of remaining style and code-fence items.
- **Targets:** `execute`, `ship`, `plan`, `pivot`, `fast`, `review`,
  `scope`, `triage`, `ask`, `challenge`, `defend`, `practice`,
  `forge`, `orient`, `explain`, `roadmap`, `artifacts`, `init`,
  `design`, `docs/cheatsheet.md`, and `.state/conventions.md`.
- **Related:** Follows `2026-12-15-v7-wave2-contracts`; Wave 4
  (`docs/tech-talk/` sync, `7.0.0` version bump, PR, and GitHub
  release) follows on `release/v7`.

## Problem

1. `## Reference Format` across 9 skills and `conventions.md:146-148`
   enforces terminal-only short basenames without allowing
   repo-relative paths when an IDE host renders clickable links or
   when a basename is ambiguous in monorepos.
2. Small model-agnostic guardrails remain across 13 skills:
   `conventions.md` exemption and explicit phase selection order in
   `execute`, `Plan Status` gate and `No code changes` rule in
   `ship`, explicit-approval wording, DoD coverage, and no-tooling
   Self-Audit checkbox wording in `plan` and `pivot`, active-plan and
   phase matching and severity-to-verdict mapping in `review`,
   `Open Questions` in `scope`, test side-effect distinction and
   single-cause theory allowance in `triage`, broader read-only git
   allowlist in `ask`, `Felt` ordering in `challenge` and `defend`,
   offline/stateless fallbacks in `challenge` and `practice`, and
   `Reference Format` / model-default caution in `forge`.
3. Five frontmatter descriptions lack trigger or sibling
   disambiguators (`orient`, `explain`, `ask`, `triage`, `roadmap`).
4. Minor style and doc drift remains: one 73-byte line at `forge:31`,
   10 bare opening code fences across 7 skills, parallel-read
   qualifier wording in `conventions.md:90-91`, and remaining
   `docs/cheatsheet.md` items.

## Classification

- `## Reference Format` (9 skills) and `conventions.md`: architect
  decision update for IDE and monorepo portability.
- 13 skills (guardrails): heuristic gaps, stop-rule tightening, and
  offline/model-agnostic hardening.
- 5 frontmatter descriptions: trigger disambiguation.
- Style, fences, `docs/cheatsheet.md`, and `conventions.md`: wording
  and docs drift.

## Evidence

- `.state/archive/skill-audit-review/15-dec-agreed-fix-waves.md`
  Wave 3 section and Resolved Architect Decisions 1 and 4.
- Scan at `2348763`: `forge:31` is the sole prose line over 72 UTF-8
  bytes; 10 bare opening code fences exist across `artifacts`,
  `design`, `execute`, `fast`, `init`, `roadmap`, and `ship`.

## Confirmed Decisions

- `Reference Format`: keep short `name.ext:line` for plain terminals,
  and allow repo-relative paths when the host renders clickable links
  or when a basename is ambiguous in monorepos.
- `docs/cheatsheet.md`: sync remaining contract and decision-guide
  items without adding install steps.
