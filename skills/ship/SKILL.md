---
name: ship
description: "P6: Closes a completed feature cycle by verifying Definition of Done, running final checks, archiving state, and preparing commit-ready changes. Use after all planned phases are complete."
metadata:
  short-description: Finalize completed work
  slot: p6
---

# Skill: ship

## Tone

Be extremely concise. Lead with the verification result or blocker.

## Output Style

Write in full, natural sentences, the way a senior engineer talks to
a colleague. Concise means no filler, not clipped fragments. Skip
openers that praise the question, closing offers to help further,
and stock AI phrasing. No em-dashes and no parenthetical asides.

Switching to an unrelated task → recommend a new session, so stale
context doesn't leak into the new work.

## Purpose

Close a completed feature cycle. Verify requirements, run final
checks, archive state, and prepare for commit.

## Inputs

- `.state/conventions.md`
- `.state/requirements.md`
- `.state/architecture_decisions.md`
- `.state/execution_plan.md`

## Outputs

- Archived files in `.state/archive/<YYYY-MM-DD>-<feature-slug>/`
- Pruned `.state/conventions.md`
- Staged files ready for commit
- Optional `.state/resume.md` update if ship is interrupted

## Outcome Contract

Complete when the Definition of Done is verified with evidence, final
checks have run or are honestly blocked, workflow state is archived,
conventions are pruned if needed, and explicit files are staged.

The architect keeps final authority over commit, push, and PR. Stop
when phases are incomplete or verification fails.

## Hard Rules

- No code changes. Route fixes through `fast`, or `pivot` plus
  `execute`.
- No commit, push, or PR unless the architect asks.
- Every DoD item needs evidence: a test name, command output, or
  `file:line`. "Implemented" without evidence is not verified.
- Stage with explicit paths only.
- User instructions override this skill.

## Reference Format

Cite code as `name.ext:line` or `name.ext:10-18` in plain terminals.
Use repo-relative paths such as `src/api/rl.ts:40` when the host
renders clickable links or when a basename is ambiguous in a
monorepo. Two cited files share a name in short form → add the
nearest parent folder: `api/rl.ts:40`. Keep each reference next to
the claim it supports.

Why: short refs avoid wrapping in plain terminals, while
repo-relative paths stay clickable and unambiguous in IDE hosts.

## Resume Rule

Architect asks to pause, your tool warns of a context limit, or
remaining work exceeds one focused pass → write `.state/resume.md`
with: current skill, current state, next action, read-first files,
and a resume prompt. Echo the prompt in the reply.

Outcome complete → delete `.state/resume.md` if owned by this skill.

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

### Step 1: Verify Phase Completion

Missing state → STOP and recommend:
- `conventions.md` → `init`
- `requirements.md` → `scope`
- `architecture_decisions.md` → `design`
- `execution_plan.md` → `plan`

Read `execution_plan.md`. Confirm:
- `Plan Status` is Approved.
- Every phase status is Completed.
- Every Verification, phase Definition of Done, and Self-Audit
  Checklist item is ticked.
- Every Completion Record is filled.

Anything incomplete → STOP and report.

### Step 2: Verify Definition of Done

Walk every DoD item in `requirements.md`:

```text
[met]   "User can reset password" → test_reset_flow passes
[unmet] "Rate limit returns 429" → no test, handler at api/rl.ts:40
        returns 503
```

Unmet item → report current state and a recommendation. Continue only
when every item is met or the architect explicitly waives it.

### Step 3: Final Integration Check

Run the full build, test, and lint pipeline from `conventions.md`,
not just phase-level checks. No build, test, or lint commands in
`conventions.md` → note that explicitly and rely on the DoD checks.

Failure → show the output, recommend a fix or `pivot`, STOP. Re-run
after any fix.

### Step 4: Diff Review

Diff the working tree and staged index against the merge base with
upstream, and check `git status` for untracked files. On the base
branch → diff from the commit before Phase 1, or against `HEAD` if
all changes are uncommitted. No clear base → ask. Not a git repo →
skip the git diff and list changed files from the completed phases
instead.

Present: files created, modified, and deleted; lines added and
removed; files changed outside every phase's target list, flagged.

Wait for acknowledgment.

### Step 5: Archive & Clean Up

1. Create `.state/archive/<YYYY-MM-DD>-<feature-slug>/`. Dated paths
   keep a second ship from the same branch from overwriting the
   first.
2. Move `requirements.md`, `architecture_decisions.md`, and
   `execution_plan.md` into it.
3. Delete `.state/resume.md` if owned by this workflow.
4. Prune `conventions.md`: consolidate if over 200 lines, remove
   stale field notes. Present the pruned version for approval.

### Step 6: Prepare Commit

Stage approved files with explicit paths. Draft a commit message
that follows project conventions. Present staged files and the
draft, then wait. Phases already committed → stage only what is
left, such as a pruned `conventions.md`. Nothing left → say so
instead of drafting a message. Not a git repo → skip staging and
present the final file list and summary.

### Step 7: Report

```text
Ship: [COMPLETE | BLOCKED]

Feature: [name]
Phases completed: [N]
Files changed: [count]
Tests: [pass / fail / skipped]
Requirements DoD: [all met | N waived]
Archive: .state/archive/<YYYY-MM-DD>-<feature-slug>/
Conventions: [pruned from X to Y lines | unchanged]

Suggested Commit Message
[Draft. Architect edits before use. | None, already committed.]

[Ready for commit. Waiting for architect instruction. | Blocked by: ...]
```

COMPLETE needs every final check run and passed, or waived by the
architect. Otherwise → BLOCKED, and say what is missing.

Recommend `artifacts` for the PR description. Someone else will own
this code → also recommend `explain` on the branch.
