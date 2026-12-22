# Closeout: v8 wave 4 context

- **Status:** Complete on Claude. Gemini confirmation pending.
- **Date:** 2026-12-22
- **Branch:** `v8`

## Touched

- **Skills:** `execute`
- **Tests:** `execute-paused`, `execute-interrupted`, `base.sh`,
  `evals/README.md`

## Key Fixes

- `execute` ticks each check as it passes, so an interrupted session
  shows what was proven.
- A phase the architect paused continues from its handoff note without
  a second ask. Failed phases, crashes with no note, and notes that
  don't match the files still stop.

## Lessons

- Both Claude models recover well from a killed session, because the
  plan and the worktree hold the state.
- Neither delegated to subagents, even on a large scan. Don't add
  terms for that without a case that needs them.
- Test a new gate case with the gate removed, and read any failure
  before trusting it.

## Pending, before PR #2 leaves draft

After the Antigravity quota resets, around 2026-12-25:

1. Reinstall the plugin: `agy plugin install .`
2. The runs in the wave 3 closeout.
3. `evals/run-agy.sh gemini-4-neon-medium execute-paused
   execute-interrupted`, once

## Residual Risks

- Edit 2 relaxes a stop and is unproven on Gemini.
- Automatic context compaction inside one session is untested.
- Mismatch and kill probes ran once per model.

## Recommended Commit Message

chore: fix v8 wave 4 context gaps in execute
