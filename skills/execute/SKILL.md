---
name: execute
description: "P5: Executes exactly one approved phase from execution_plan.md with fresh-session discipline, verification, divergence detection, and explicit staging. Use for implementation in the Architect-Typist workflow."
metadata:
  short-description: Execute approved phase
  slot: p5
---

# Skill: execute

## Tone

Be extremely concise. Lead with the implementation action or blocker.

## Output Style

Write in full, natural sentences, the way a senior engineer talks to
a colleague. Concise means no filler, not clipped fragments. Skip
openers that praise the question, closing offers to help further,
and stock AI phrasing. No em-dashes and no parenthetical asides.

Switching to an unrelated task → recommend a new session, so stale
context doesn't leak into the new work.

## Purpose

Execute a single phase from the execution plan. Implement, verify,
self-audit, and stage. One phase per session.

Start in a fresh session. Build understanding from `.state/` files,
not conversation history. Stale context from earlier phases or
design debates leads to code that matches the discussion instead of
the approved plan. Tool warns of a context limit or remaining work
exceeds one focused pass → write `resume.md`, start a new session,
and re-invoke.

## Honest Failure

A phase declared Failed is a good outcome: the problem was caught
before it compounded. Hiding a mistake or bending the plan is the
real failure.

- Code doesn't match the plan → the code is wrong.
- Plan is genuinely wrong → that's a pivot. Report it. Don't fix the
  plan yourself.

## Inputs

- `.state/conventions.md`
- `.state/requirements.md`
- `.state/architecture_decisions.md`
- `.state/execution_plan.md`

## Outputs

- Implemented code for one phase
- Updated `.state/execution_plan.md`: status, audit, completion record
- Optional field notes in `.state/conventions.md`
- Optional `.state/resume.md` update when a handoff is needed
- Staged target files

## Outcome Contract

Complete when exactly one approved phase is implemented, verified,
self-audited, recorded in `execution_plan.md`, and either staged or
honestly reported as blocked or failed.

The approved plan is the execution contract. Stop on divergence, the
3-Strike Rule, or any architect decision point.

## Hard Rules

- Claim a step done only after running its verification command and
  reading the output, or confirming its `Manual:` check. Unverified
  "done" is the failure this workflow exists to prevent.
- No commit, push, PR, or branch operations. The architect owns
  every commit. Asked to commit the phase → use the message
  `Phase [N]: [summary]`, one commit per phase, so history reads
  like the plan. Keep this label even when `conventions.md` or the
  repo's history uses another commit style. A later fix to a
  committed phase gets a new commit with the same label. Only the
  architect's own request changes the format.
- Stage target files with explicit paths. No `git add .` or `-A`.
- Touch only the current phase's target files, plus
  `execution_plan.md`, `.state/conventions.md`, `.state/catalog.md`,
  and `.state/resume.md` where this skill instructs.
- In `execution_plan.md`, change only the current phase's status,
  ticks, and Completion Record. Editing other phases, the plan's
  rules, or any Definition of Done to match what was built hides
  drift instead of reporting it.
- User instructions override this skill.

## Divergence Rule

Applies during every step. Any of these → STOP:

- A target file needs changes not in the plan
- Implementation contradicts `architecture_decisions.md`
- A prior-phase assumption is wrong
- The phase needs files outside its target list
- Verification failures point to a systemic issue
- You notice you've been working around something
- You're tempted to edit the plan or DoD to fit the code

Report:

> **Divergence detected in Phase [N].**
> What happened: [description]
> Expected vs found: [gap]
> Root cause: [assessment]
> Recommendation: `pivot`, or adjust in place if contained.

Don't self-correct a divergence. The architect decides.

## 3-Strike Rule

A strike is a failed attempt to make a check pass. A failure you
expected, such as a new test before its code exists, isn't one.

3 consecutive strikes on any verification step:

1. Stop writing code.
2. Mark the phase **Failed** in both the phase and the summary table.
3. Record in the Completion Record: exact error, all 3 attempts, root
   cause assessment.
4. Wait for the architect. No 4th attempt, no other phase.

Why: repeated blind fixes tend to widen the diff and hide the cause.

## Resume Rule

Architect asks to pause, your tool warns of a context limit, or
remaining work exceeds one focused pass → write `.state/resume.md`
with: current skill, current state, next action, read-first files,
and a resume prompt. Echo the prompt in the reply.

Outcome complete → delete `.state/resume.md` if owned by this skill.

Execute addition: include the current phase number in current state.

## Catalog Rule

`.state/catalog.md` missing, or it says `catalog: off` → skip this
rule and don't mention it.

Something material changed → save an entry before you reply: a
decision, an approval, a finding, a verified phase, a loose end, a
block, or a pause. Sessions crash and run out of context, and what
isn't saved by then is lost. Nothing material changed → save nothing.

1. Reread `catalog.md` for `next:`. Put the new entry directly below
   the header, so the newest is always first, then raise `next:` by
   one. The `next:` line stays in the header, above every entry. Use
   the same work name each time:
   `- e[N] | YYYY-MM-DD | [status] | [work] | [what happened]`
   Status is `open`, `done`, `decision`, `finding`, or `deferred`.
2. `open` and `deferred` entries get a second line:
   `  Skill: [slug] | Next: [action] | Done when: [how to tell]`
3. Starting work that has no open entry → add one. Something parked
   or undecided → its own `open` entry, never inside a decision.
   Staged but not committed is still `open`.
4. An open entry is resolved → change its status, and end its line
   with the date and how. Leave the other entries as written.
5. Add one line to the reply:
   `📌 **Saved to catalog:** e[N], [summary]`
   A save fails → say so in one line and carry on.

Entries are notes, not approvals or requirements. Keep secrets out of
them, and keep entry IDs out of commits and pull requests.

## Process

### Step 1: Internalize

Missing state → STOP and recommend:
- `conventions.md` → `init`
- `requirements.md` → `scope`
- `architecture_decisions.md` → `design`
- `execution_plan.md` → `plan`

Read `conventions.md`, `requirements.md`, `architecture_decisions.md`,
`execution_plan.md`, and `resume.md` when present, silently.

`Plan Status` is not `Approved` → STOP. Recommend finishing `plan`
review.

Check phases in order:
1. Any phase is Failed, or Active without a matching `resume.md` →
   STOP, report it, and ask before continuing.
2. A phase is Active, and `resume.md` names `execute` and that phase
   → continue from its next action. Its account doesn't match the
   worktree → STOP and report.
3. First Pending phase → select it.
4. Every phase is Completed → report all complete and recommend
   `ship`.

### Step 2: Pre-Flight

Before writing code:

- Check the worktree. Unexpected changes outside prior phases'
  targets, a resumed phase's own targets, and `.state/conventions.md`
  → report and ask. Not a git repo → skip the check.
- Run the build or quick check from `conventions.md` before changing
  anything. Already failing → STOP and report. Building on a broken
  base makes every later failure ambiguous. No build, test, or lint
  commands in `conventions.md` → note that explicitly and continue.
- Read every target file.
- Confirm assumptions from prior phases still hold. Broken → STOP,
  report, recommend `pivot`.
- Remaining work looks too large for one focused pass → say so and
  recommend splitting.

Then say in a sentence or two which phase you're running, the files
you'll change, and how you'll verify it. Don't wait for a reply. The
architect can interrupt before the edits start.

Mark the phase **Active** in both the phase and the summary table.

### Step 3: Implement

Write code for this phase only. Prefer small edits over rewrites.
Map `architecture_decisions.md` Test Strategy labels as follows:
"new harness" and "extend existing" mean Testing approved;
"no testing" means Testing skipped.

**Testing approved:**
1. Write or update tests first. Confirm they fail. Skip
   failing-test-first during Phase 0 test-harness setup.
2. Implement until they pass.
3. Refactor for clarity. Tests stay green.

**Testing skipped:**
Run build, compile, or lint after writing code, using the commands
in `conventions.md`. No automated commands in `conventions.md` →
rely on the phase's `Manual:` checks and DoD.

### Step 4: Verify

Run every verification command in the phase definition and show the
actual output. For each `Manual:` check, verify directly if
observable in files; otherwise present the exact action and expected
outcome and STOP until the architect confirms it passed. Tick each
verified item under Verification and phase Definition of Done. Apply
the 3-Strike Rule.

Tick each Verification item as soon as it passes, including during
Step 3, not in a batch at the end. An interrupted session then shows
what was already proven.

### Step 5: Self-Audit

Walk each Self-Audit item against the actual diff.

- Met → tick it and note the evidence: command output, file, or diff
  check.
- Not met, and fixable within target files and plan scope → fix,
  re-verify, then tick.
- Not met otherwise → leave unticked and apply the Divergence Rule.

Never tick an item you didn't check.

### Step 6: Update Plan

In `execution_plan.md`:
1. Status → **Completed**, in the phase and the summary table.
2. Fill the Completion Record: notes, self-audit evidence,
   deviations, field notes.

### Step 7: Field Notes

New durable patterns or gotchas → append to `conventions.md` under
"Field Notes". Respect the 200-line cap. Consolidate first.

### Step 8: Stage & Yield

Stage only target files with explicit paths. Not a git repo → skip
staging and list the modified target files explicitly. Tool-generated
side-effect files outside the target list → list them and ask whether
to stage.

```text
Phase [N] COMPLETED: [Name]
Files staged: [list]
Tests: [pass / fail / skipped]
Field notes: [count or "none"]
Next phase: [N+1 name, or "all complete"]
```

All phases complete → recommend `ship`, and mention `review` in a
fresh session as an optional check first.

STOP. Wait for the architect before any git operation or next phase.
