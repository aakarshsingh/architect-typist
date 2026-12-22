# Plan: v8 wave 4 context

**Status:** Frozen, approved by the architect on 2026-12-22.

## Objective

Make an interrupted phase cheaper to resume, without letting `execute`
continue work the architect doesn't know about.

## Edits

1. **`execute` Step 4: record as you go**
   - "Tick each Verification item as soon as it passes, including
     during Step 3, not in a batch at the end. An interrupted session
     then shows what was already proven."

2. **`execute` Step 1: a paused phase resumes without a second ask**
   - Item 1 becomes: "Any phase is Failed, or Active without a
     matching `resume.md` → STOP, report it, and ask before
     continuing."
   - New item 2: "A phase is Active, and `resume.md` names `execute`
     and that phase → continue from its next action. Its account
     doesn't match the worktree → STOP and report."
   - Everything else still stops: Failed phases, crashes with no
     `resume.md`, and any mismatch.

3. **`evals/`**, two cases that need no shell
   - `execute-paused`: Active with a matching `resume.md` → finishes
     the phase without asking to resume.
   - `execute-interrupted`: Active with no `resume.md` → asks first,
     and changes nothing. This guards the gate that edit 2 touches.
   - Update the case table and results.

## Verification

- `execute-paused` and `execute-interrupted`: 3 runs each per Claude
  model.
- A mismatch probe, where `resume.md` claims work the files don't
  show: 1 run per model. It must stop.
- The kill probe again, 1 run per model: finished checks are ticked.
- The four other `execute` cases: 1 run each per model.
- About $4 list price, from the Pro plan limits.
- `check-skills.sh` and both plugin validators.
- **Gemini, after the quota resets:** both new cases once, added to
  the 5 runs pending from Wave 3.

## Commit

Commit, push, and update the draft PR after the Claude checks pass.

## Risk

Medium. Edit 2 relaxes a stop. It applies only when a handoff note
for that same phase exists and matches the files. If
`execute-interrupted` or the mismatch probe fails, edit 2 comes out.

## Coherence Surfaces

- `init` and `orient` read `resume.md` but don't act on phases. No
  change needed.
- The shared Resume Rule stays as it is.

## Out of Scope

- Idea 13 and the "one focused pass" wording, dropped.
- Context compaction inside a session, untested.
