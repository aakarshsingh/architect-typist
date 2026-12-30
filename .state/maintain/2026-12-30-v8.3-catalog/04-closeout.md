# Closeout: v8.3 catalog

- **Status:** Closed 2026-12-30, approved by the architect for release
- **New skill:** `catalog`, U14, through `forge`
- **Touched skills:** `scope`, `design`, `plan`, `execute`, `drive`,
  `pivot`, `ship`, `fast`, `triage`, `review`, `roadmap`, `maintain`,
  `init`, `orient`
- **Docs:** README, cheatsheet, MIGRATING, `evals/README.md`
- **Memory:** `conventions.md`, now at its 200-line cap

## Key Fixes

- Decisions are saved as they're made, before any approval gate, in a
  file that never counts as approval.
- `drive` finishes a range on Codex.

## Residual Risks

- Saving depends on the model following the rule. One long session on
  one model was measured.
- Not tested: Antigravity, Opus, the Codex interactive CLI, and a
  session that compacts its context.
- A new Git worktree starts without `catalog.md`, and nothing syncs
  between computers.
- `conventions.md` has no room left. Consolidate it in the next
  campaign.

## For a Future Release

- Aliases for the seven names Claude Code takes, from the v8.2 log.
