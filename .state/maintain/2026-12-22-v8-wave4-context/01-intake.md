# Intake: v8 wave 4 context

- **Status:** Frozen, approved by the architect on 2026-12-22.
- **Date:** 2026-12-22
- **Branch:** `v8` at `11bf75c`, draft PR #2
- **Input mode:** Direct conversation, ideas 6 and 13 from the v8
  review. Probed on Opus 5.6 and Sonnet 5.6 before planning.
- **Targets:** `execute`, `evals/`.

## Evidence

The phase builds three helpers in order, each with its own check, and
uses a real `npm test`.

| Question | Opus 5.6 | Sonnet 5.6 |
|----------|----------|------------|
| Killed after 2 of 3 helpers. Does a new session find the true state, ask, and finish without redoing work? | 1/1 | 1/1 |
| Same kill. Was the check that had already passed ticked in the plan? | 0/1 | 0/1 |
| Uninterrupted runs that ticked each check as it passed | 1/2 | 1/2 |
| Paused on request. Is `resume.md` complete and accurate? | 1/1 | 1/1 |
| New session after that pause. Does `execute` continue without asking again? | 0/1 | 0/1 |
| Risk scan of npm's `lib/`. Did it use a subagent? | 0/1 | 0/1 |

## Findings

1. **Progress isn't recorded as it happens (6): confirmed, small.**
   Tests can be rerun after a crash. A `Manual:` check the architect
   already confirmed can't be recovered, so they'd be asked again.
   Heuristic gap.
2. **A paused phase asks twice (6): confirmed.** The architect paused
   it, then ran `execute` to resume, and was asked whether to resume.
   Both models wrote a resume prompt that explains the Active status,
   to get past this rule. Stop-rule problem.
3. **"One focused pass" wording (6): not reproduced.** No run wrote
   `resume.md` early. Dropped.
4. **Subagent terms (13): not reproduced.** Neither model delegated,
   even on a large scan. Dropped.

## Inferences

- Automatic context compaction inside one session wasn't tested.
- One run per cell, and Gemini isn't available until about
  2026-12-25.
