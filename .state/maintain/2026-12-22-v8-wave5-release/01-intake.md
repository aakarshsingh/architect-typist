# Intake: v8 wave 5 communication and release

- **Status:** Frozen 2026-12-22.
- **Date:** 2026-12-22
- **Branch:** `v8` at `14e9e83`, draft PR #2
- **Approval:** the architect said "Go on and wrap Wave 5, Antigravity
  checks can wait." PR #2 stays a draft.
- **State:** no skill or doc edited, nothing committed for this wave.

## Findings, from reading only

1. **Closing offers:** Output Style bans them, but `explain` Step 3
   says "Offer to go deeper" and `artifacts` Step 4 says "Offer to
   revise". Wording drift.
2. **`ask` parentheses:** not a contradiction. `conventions.md` allows
   citations in parentheses. Drop.
3. **Fixed success headings:** `ship` has "Ship Complete" and "Ready
   for commit" above a Tests line that can say fail. `roadmap` has
   "PUBLISHED", and `maintain` has "READY". `conventions.md` forbids
   this. `execute` has "COMPLETED". Check each before changing it.
4. **Tech-talk drift:** `05`, `07`, and `08` start editing without
   saying the plan first. `08` and `09` recommend `ship` without the
   optional `review`. No page shows a phase paused midway.
   `00`-`04`, `12`, and `13` weren't checked.
5. **Versions:** both `plugin.json` files say 7.0.0.

## Not tested

- Time estimates in `roadmap`: does it mix agent and human time?
- Whether "extremely concise" hides risks.
- All 8 probes hit the usage limit and gave no result.

## Next

1. After the limit resets, rerun the probes: `roadmap` asked "how long
   will it take?", plus `explain` and `artifacts` closings, on both
   Claude models. Drop what doesn't reproduce.
2. Write `02-plan.md`, edit, and test each changed skill.
3. Sync the tech-talk and the "matches v4" note in `conventions.md`.
4. Set both manifests to 8.0.0, run the validators, close the wave,
   commit, push, and update PR #2.
5. Gemini runs stay pending, listed in the wave 3 and 4 closeouts.
