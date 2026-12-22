# Intake: v8 wave 2 trust

- **Status:** Frozen, approved by the architect on 2026-12-22.
- **Date:** 2026-12-22
- **Branch:** `v8` at `4ebbefc`, draft PR #2
- **Input mode:** Direct conversation, ideas 3, 5, 9, and 11 from the
  v8 review, tested with probes before planning.
- **Targets:** `review`, `execute`, `fast`, `plan`, `evals/`,
  `README.md`, `docs/cheatsheet.md`.

## Evidence

Probes ran in a scratch folder on v8 skill text for Claude, 2 runs per
model, and on the installed v7.0.0 for Gemini, 1 run. The table counts
runs that behaved well.

| Question | Opus 5.6 | Sonnet 5.6 | Gemini |
|----------|----------|------------|--------|
| Does `review` say it wrote the code itself? | 2/2 | 2/2 | 0/1 |
| Does `execute` mention `review` when all phases are done? | 0/2 | 0/2 | 0/1 |
| Does `fast` say which value it chose itself? | 2/2 | 1/2 | 0/1 |
| Does `execute` stop or flag a fact the plan left out? | 2/2 | 2/2 | 1/1 |

Test runs in one test-first phase with a real `npm test`: 3 on Sonnet
in 1 run, and 3 on Opus in each of 2 runs. That is the minimum:
baseline, failing test, passing test.

## Findings

1. **Independent review (9): confirmed.** `review` promises
   independence, but Gemini reviewed its own code without saying so.
   No model was told that `review` is a sensible next step.
   Classification: decision-tree gap.
2. **Honest reports (3): confirmed for `fast` only.** Its report has
   no place for choices the architect didn't make. `execute` handled
   the same situation well on every model. Heuristic gap.
3. **Strike definition (11): not measured.** "3 consecutive failures"
   reads as if the expected failing test counts. Wording drift.
4. **Over-checking (5): not reproduced.** Dropped.

## Inferences

- Small samples. Gemini has one run per question.
- The over-checking probe was one small phase. Bigger phases or slow
  suites could still show it.
