# Closeout: v8 wave 2 trust

- **Status:** Complete, awaiting commit approval.
- **Date:** 2026-12-22
- **Branch:** `v8`

## Touched

- **Skills:** `review`, `execute`, `fast`, `plan`
- **Tests:** two new cases, one new grader, results in
  `evals/README.md`
- **Docs:** `README.md`, `docs/cheatsheet.md`,
  `.state/conventions.md`

## Key Fixes

- `review` says when it isn't independent. Gemini went from 0/1 to
  1/1.
- `execute` offers `review` once every phase is done. It went from 0
  of 5 runs to 7 of 7.
- `fast` reports its own choices, and can't say READY with an unrun
  check.
- A strike is a failed attempt, not an expected failing test.

## Lessons

- A fixed success heading in a report template gets copied by literal
  models. Promoted to `conventions.md`.
- A grader that checks two things at once gives split votes.

## Residual Risks

- The strike wording wasn't tested.
- Gemini has 1 run for most cases.
- `ship` and `roadmap` also have fixed success headings. Each comes
  after a stop on failure, and no failure was seen. Check in Wave 5.

## Carried to Wave 3

- `triage` on Gemini doesn't report planted instructions.
- Split the `fast-report` grader into two.

## Recommended Commit Message

chore: fix v8 wave 2 trust gaps in review, execute, and fast
