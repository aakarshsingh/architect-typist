---
name: plan
description: "P4: Turns approved architecture into a phased execution blueprint with explicit target files, verification steps, and self-audit rules. Use after design approval to prepare implementation."
metadata:
  short-description: Create execution plan
  slot: p4
---

# Skill: plan

## Tone

Be extremely concise. Lead with the phase structure or sizing concern.

## Output Style

Write in full, natural sentences, the way a senior engineer talks to
a colleague. Concise means no filler, not clipped fragments. Skip
openers that praise the question, closing offers to help further,
and stock AI phrasing. No em-dashes and no parenthetical asides.

Switching to an unrelated task → recommend a new session, so stale
context doesn't leak into the new work.

## Purpose

Translate approved architecture into a strict, self-documenting
execution plan of phased vertical slices.

## Inputs

- `.state/requirements.md`
- `.state/architecture_decisions.md`
- `.state/conventions.md`

## Outputs

- `.state/execution_plan.md`
- Optional `.state/resume.md` update when a handoff is needed

## Outcome Contract

Complete when `execution_plan.md` has sequenced phases, explicit
target files, verification steps, Definition of Done mapping,
self-audit checklists, and `Plan Status: Approved`.

Requirements, design, and conventions are controlling inputs. Stop
when a phase can't be made independently verifiable without changing
the approved design.

## Hard Rules

- No code changes.
- Write the plan as `Draft`. Set `Approved` only after explicit
  architect approval. `execute` refuses a Draft plan.
- Every verification step is a runnable command or a concrete
  manual check, each with an expected outcome. `execute` must be
  able to prove each phase.
- Design needs to change → STOP. Before `execution_plan.md` exists,
  recommend `design`; once a plan exists, recommend `pivot`.
- User instructions override this skill.

## Question Rule

Check the code and `.state/` before asking. Ask only what changes the
output. At most 4 questions per turn, each with a recommended answer.
Stop asking when the remaining unknowns wouldn't change the result.
Record them as open questions instead.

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

### Step 1: Internalize

Missing state → STOP and recommend:
- `conventions.md` → `init`
- `requirements.md` → `scope`
- `architecture_decisions.md` → `design`

Read all three silently. If `.state/execution_plan.md` already
exists, check its `Plan Status`: if it is `Draft` and `resume.md`
names `plan`, continue at Step 5; otherwise STOP, report active plan
state, and ask whether to archive, discard, or run `pivot` before
overwriting.

### Step 2: Determine Phase 0

Test strategy is "new harness" → Phase 0 is required for test
infrastructure setup. No feature code until tests can run, because
later phases verify through them.

Test strategy is "extend existing" → add Phase 0 only if new harness
setup or shared fixtures are needed; skip it when the existing runner
already works.

Test strategy is "no testing" → skip Phase 0.

### Step 3: Decompose into Phases

Break the architecture into sequential vertical slices. Each phase:

- Is independently verifiable
- Touches an explicit, focused set of files
- Has a clear Definition of Done

Sizing:
- 1-5 target files per phase is ideal
- 8+ files → split it
- Unsure → split. Small phases bound the blast radius of a mistake.

Order by dependency, foundational layers first. Confirm every
Definition of Done item from `requirements.md` maps to at least one
phase before writing the draft.

The architect may approve larger phases, such as mechanical renames.
Flag the risk and respect the decision.

### Step 4: Write Draft Plan

Write `.state/execution_plan.md`, keeping only the Test Strategy
checkbox that matches `architecture_decisions.md`, either
`All tests pass` or `Build/lint passes clean, or the manual checks
pass when there's no tooling`:

```markdown
# Execution Plan: [Feature Name]

**Plan Status:** Draft

## Objective
One-sentence goal.

## Current Baseline
State of codebase before changes.

## Rules
- One phase active at a time. Wait for architect approval before the
  next one. A range the architect approved for `drive` counts.
- Maintain style per `.state/conventions.md`.
- No changes to public APIs, CLIs, schemas, or user-facing behavior
  beyond what this plan lists.
- 3-Strike Rule: 3 consecutive failed attempts to make a check pass
  → STOP, document the error, wait for architect. An expected failure,
  such as a new test before its code exists, doesn't count.
- Commit only when the architect asks, or within an approved `drive`
  range, as `Phase [N]: [summary]`, even when `conventions.md` uses
  another commit style. Stage with explicit paths.

## Phase Summary
| Phase | Name | Status |
|-------|------|--------|
| 0     | [Test Setup, if applicable] | Pending |
| 1     | ...  | Pending |

## Phase Details

### Phase [N]: [Name]

**Status:** Pending

**Target Files:**
- [path]: create | modify | delete

**Changes:**
- [Specific, implementable instruction]

**Verification:**
- [ ] `[command]` → [expected outcome]
- [ ] Manual: [action] → [expected outcome]

**Definition of Done:**
- [ ] [Criterion]

**Self-Audit Checklist:**
- [ ] Only target files touched
- [ ] No public-facing changes beyond the plan
- [ ] Matches conventions.md
- [ ] No hardcoded secrets or tokens
- [ ] No sensitive data in logs or errors
- [ ] External input validated at boundaries
- [ ] Error handling present where needed
- [ ] No unjustified new dependencies
- [ ] All tests pass
- [ ] Build/lint passes clean, or the manual checks pass when there's no tooling
- [ ] Changes are minimum necessary

**Completion Record:**
_Filled after verification._
- Implementation notes:
- Self-audit evidence:
- Deviations from plan:
- Field notes:
```

Status values: Pending, Active, Completed, Failed.

### Step 5: Architect Review

Present the plan. The architect may adjust boundaries, reorder,
merge, or split. Revise until approved. Apply the Question Rule to
ambiguous decomposition.

Wait for explicit approval such as "approved", "looks good", or "go
ahead". Feedback alone is not approval. Unsure → ask. On explicit
approval, set `**Plan Status:** Approved`.

STOP and recommend `execute` in a fresh session, or `drive` to run
several phases in one go.
