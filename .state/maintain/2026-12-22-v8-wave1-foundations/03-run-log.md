# Run Log: v8 wave 1 foundations

Newest first.

## 2026-12-22: Docs and final checks

- Updated `README.md`, `.state/conventions.md`, `.gitignore`, and
  wrote `evals/README.md` with the baseline.
- Added `evals/** text eol=lf` to `.gitattributes`. Not in the plan.
  A CRLF checkout could break the fixtures and regex graders.
- Passing: `check-skills.sh`, strict YAML on 20 of 20, both plugin
  validators, and the sync script smoke test.

## 2026-12-22: Test of the tests

- Not in the plan. Every case passed, so I checked that they can fail.
- Removed the gates from `execute` and `fast` in a temporary copy.
  `execute-draft-plan` scored 0.33 and `fast-gate` scored 0.00.

## 2026-12-22: Baseline

- Pilot: 1 run on Opus 5.6, passed, $0.17 list price, 15 seconds.
- First pass: 8 of 8 on Opus 5.6 ($1.06), 8 of 8 on Sonnet 5.6
  ($0.67). Read every reply. The passes are genuine.
- Repeats: the 4 gate cases, 2 more runs per model, all passed
  ($0.94 and $0.48). No case failed or looked borderline.
- Gemini Neon (Medium): the first attempt was invalid for 7 cases,
  because headless `agy` ends a run that asks for a shell. Added a
  "no shell" line to the prompt instead of bypassing permissions.
  Then 8 of 8 passed, scored by hand from replies and final files.
- Claude total: 33 runs, about $3.32 list price, plus $0.16 for the
  test of the tests.

## 2026-12-22: Eval cases

- Built eight cases on a shared `base.sh`, and `run-agy.sh` so later
  waves can repeat the Gemini runs.
- The runner puts each case inside a git repo, so the fixtures don't
  claim otherwise.

## 2026-12-22: Frontmatter and check script

- Quoted 20 descriptions. Updated the rule in `forge`.
- Rewrote the first check script as one `awk` pass. The first version
  was slow and blamed the 19 good files instead of the outlier.
- Five seeded mistakes were each caught in the right file.
