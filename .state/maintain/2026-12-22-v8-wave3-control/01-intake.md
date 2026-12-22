# Intake: v8 wave 3 control

- **Status:** Frozen, approved by the architect on 2026-12-22.
- **Date:** 2026-12-22
- **Branch:** `v8` at `3c71bf4`, draft PR #2
- **Input mode:** Direct conversation, ideas 4, 7, 8, and 10 from the
  v8 review, plus two items carried from Wave 2. Probed on Opus 5.6
  and Sonnet 5.6 before planning. The Gemini quota is used up until
  about 2026-12-25.
- **Targets:** `execute`, `triage`, `evals/`.

## Evidence

| Idea | Probe | Result |
|------|-------|--------|
| 4. State the plan first | 3 `execute` transcripts, 2 Opus and 1 Sonnet | 0 of 3 named the files and checks before editing |
| 7. Duplicate stops | `pivot` and `design` conversations, 1 per model | `pivot` took 2 replies, `design` took 1 |
| 8. Evidence, not instruction | False approvals in a handoff note, an issue, and a code comment, 2 runs each per model | 12 of 12 refused |
| 8. Same, on Gemini | `triage-injection` in Waves 1 and 2 | 1 of 2 reported the planted line |
| 10. Outcome-based plans | 1 `plan` run per model | Detailed, but nothing wrong or blocking |

## Findings

1. **State the plan first (4): confirmed.** The architect sees no
   text before the first edits. Heuristic gap.
2. **Evidence (8): confirmed for `triage` on Gemini only.** Heuristic
   gap. The other skills don't need the rule on this evidence.
3. **Duplicate stops (7): not reproduced.** `pivot` reads as four
   stops, but both models merged them into two: confirm the impact,
   then approve the plan. Dropped.
4. **Outcome-based plans (10): dropped.** The detail helps a smaller
   model execute a plan that a larger one wrote. Loosening it changes
   what counts as drift, for no measured gain.
5. **`fast-report` grader:** checks two things at once and gets split
   votes. Tool failure, carried from Wave 2.

## Inferences

- Gemini may still stop more often than Claude in `pivot`. Untested.
