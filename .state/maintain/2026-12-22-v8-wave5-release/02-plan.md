# Plan: v8 wave 5 communication and release

**Status:** Frozen. The architect approved finishing this wave on
2026-12-22, before this plan was written: "Go on and wrap Wave 5",
then "Finish it". The plan stays inside the listed scope.

## Probe Results

- **Agent vs human time:** not reproduced. Both models separate coding
  time from review time. Dropped.
- **"Extremely concise" hiding risks:** not reproduced. Both models
  state risks and unproven claims in short replies. Dropped.
- **Closing offers:** neither model made one, 0 of 4. The two lines
  that ask for them contradict the shared block, so clarity edit only.
- **`ship` with a check that can't run:** both models report it as
  blocked, 4 of 4. Heading edit for consistency and other models.

## Edits

1. `explain` and `artifacts`: remove the offers.
2. `ship` and `maintain`: replace fixed success headings.
   `execute` "COMPLETED" and `roadmap` "PUBLISHED" stay, because their
   steps only reach them after success.
3. `docs/tech-talk/`: match the current output of init, scope, plan,
   execute, and ship. `conventions.md` note updated.
4. `evals/ship-unverified`: new case.
5. Version 8.0.0 in both manifests.

## Verification

- `ship-unverified`, 3 runs per Claude model. `explain` and
  `artifacts` probes, once per model.
- Full suite, once per Claude model, as the release check.
- `check-skills.sh`, both plugin validators, and the sync script.

## Out of Scope

- Gemini runs, tagging, publishing a release, and merging.
