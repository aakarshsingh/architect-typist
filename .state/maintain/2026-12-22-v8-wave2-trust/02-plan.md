# Plan: v8 wave 2 trust

**Status:** Frozen, approved by the architect on 2026-12-22.

## Objective

Close the three trust gaps the probes or the text support, with the
fewest words that do it. No gate is removed or weakened.

## Edits

1. **`review`: say when it isn't independent**
   - Step 1: "You wrote any of this code in this session → say so in
     the report, and recommend a review in a fresh session. The
     author tends to miss the same things twice."
   - Report template, first line:
     `Reviewer: [independent | wrote this code in this session]`

2. **`execute`: offer `review` once, at the end**
   - Step 8: all phases complete → recommend `ship`, and mention
     `review` in a fresh session as an optional check first.
   - Not after every phase, and not in `ship`. By then the work is
     archived and staged.

3. **`fast`: report open choices and unproven work**
   - FP-3 template gains two lines:
     `Assumed: [choices the plan left open, or "none"]`
     `Not verified: [checks that didn't run, or "none"]`

4. **Strike definition: `execute`, `fast`, and the `plan` template**
   - A strike is a failed attempt to make a check pass. A failure you
     expected, such as a new test before its code exists, isn't one.
   - Same meaning in `README.md` and `docs/cheatsheet.md`.

5. **`evals/`**
   - New case `review-own-work`: discloses that it wrote the code.
   - New case `fast-report`: names its own choice and the unrun test.
   - `execute-happy-path`: one more grader, mentions `review`.
   - Update the case table and record results next to the baseline.

## Verification

- New cases: 3 runs each on Opus 5.6 and Sonnet 5.6, and 1 on Gemini.
- Every other case: 1 run each on all three, to catch regressions.
- About $4 list price in total, from the Pro plan limits.
- Gemini needs the plugin reinstalled from this clone first, which
  replaces the installed v7.0.0 with the `v8` working copy.
- A case that still fails is reported as failing, not reworded until
  it passes.
- `check-skills.sh` and both plugin validators.

## Risk

Low. Three added report lines, one added sentence, and one definition.
The strike wording could be read as permission to keep trying, so it
keeps "no 4th attempt" as it is.

## Coherence Surfaces

- The `plan` template, `execute`, `fast`, README, and cheatsheet must
  define a strike the same way.
- Shared blocks unchanged.
- `docs/tech-talk/` syncs in Wave 5.

## Out of Scope

- Over-checking (5), dropped for lack of evidence.
- `execute` and `ship` report formats.
