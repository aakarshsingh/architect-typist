---
name: init
description: "P1: Enters a repository, establishes or resumes local .state/, analyzes project conventions, and writes conventions.md. Use when starting work in a new repository or resuming a workspace that uses the Architect-Typist workflow."
metadata:
  short-description: Initialize workspace
  slot: p1
---

# Skill: init

## Tone

Be extremely concise. Lead with the answer or action, not the
reasoning. The tone line in `conventions.md` carries this to every
downstream skill.

## Output Style

Write in full, natural sentences, the way a senior engineer talks to
a colleague. Concise means no filler, not clipped fragments. Skip
openers that praise the question, closing offers to help further,
and stock AI phrasing. No em-dashes and no parenthetical asides.

Switching to an unrelated task → recommend a new session, so stale
context doesn't leak into the new work.

## Purpose

Enter a repository. Establish or resume `.state/`. Analyze codebase
topography and document conventions.

## Inputs

None.

## Outputs

- `.state/` directory with selective `.gitignore`
- `.state/conventions.md`
- `.state/catalog.md`, on or off, from the architect's answer
- Optional `.state/resume.md` update when a handoff is needed

## Outcome Contract

Complete when the repo has a usable `.state/` baseline and
`.state/conventions.md`, or when existing baseline state has been
confirmed as the current starting point.

Stop before analysis or writes when Git state needs an architect
decision.

## Hard Rules

- No code changes. This skill writes only `.state/` and `.gitignore`.
- Existing `.state/` → report and ask before changing anything. It
  may hold work the architect hasn't finished.
- User instructions override this skill.

## Git Sync Rule

Before reading or writing tracked files:

1. Not a git repo → note that and skip sync.
2. Check branch and worktree state.
3. Merge, rebase, or cherry-pick in progress → STOP. Don't fetch or
   pull.
4. Worktree dirty → don't pull. Ask whether to continue from local
   state, then STOP until answered.
5. No remote, no upstream branch, detached HEAD, or unborn HEAD →
   note local-only state and skip fetch and pull.
6. Run `git fetch --prune`.
7. Branch diverged from upstream → STOP. Don't pull.
8. Otherwise run `git pull --ff-only`. Fast-forward fails → treat as
   divergence and STOP.

Why: pulling over local work or an in-progress operation can lose
changes the architect hasn't reviewed.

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

## Process

### Step 1: Sync

Apply the Git Sync Rule.

### Step 2: Detect State

**Fresh start, no `.state/`:**

1. Create `.state/`.
2. Add to `.gitignore`:
   ```gitignore
   .state/*
   !.state/conventions.md
   !.state/maintain/
   !.state/maintain/**
   ```
3. Proceed to Step 3.

**`.state/` exists:**

1. Read `resume.md` first if present. It names the owning skill and
   next action.
2. Read `conventions.md`. Missing → report inconsistent state, ask
   whether to rebuild `conventions.md` while keeping other live
   files intact, and on approval jump to Step 3. Ignore
   `.state/archive/`, `learning.md`, `catalog.md`, and closed dated
   `maintain/<YYYY-MM-DD>-<slug>/` subfolders.
3. Report live files and their implied position:
   - `execution_plan.md` → phase progress. Recommend `execute` or
     `pivot`.
   - `architecture_decisions.md` only → recommend `plan`.
   - `requirements.md` only → recommend `design`.
   - `roadmap.md` with Status other than Published, Local, or
     Estimate → roadmap in progress. Recommend `roadmap`.
   - `maintain/01-intake.md` present → open campaign. Recommend
     `maintain`. Dated subfolders are closed campaigns.
   - `conventions.md` only, ignoring `learning.md`, `catalog.md`,
     `archive/`, and closed dated `maintain/` subfolders → clean
     workspace.
     Recommend `scope`.
4. Ask how to proceed. STOP.

### Step 3: Analyze Topography

Determine:

- Structural paradigm: monorepo, multi-module, or standalone
- Primary languages and versions
- Build systems, package managers, and exact runnable build commands
- Test frameworks, coverage tools, and exact test commands
- Linting, formatting tools, and exact quick-check commands
- CI/CD configuration
- Commit message style, only if tooling, history, or the architect
  shows one. None shown → leave it out. A guess written here becomes
  a rule that later skills follow.

Run independent reads in parallel. Delegate broad scans to a subagent
if your tool supports it. Skip files over 100KB, plus generated,
vendored, and binary files.

### Step 4: Interview

Ask about patterns the code leaves ambiguous. Apply the Question Rule.
Simple repos need 2-3 questions. Large monorepos need more.

### Step 5: Write Conventions

Write `.state/conventions.md`:

```markdown
# Conventions

- **Tone:** Be extremely concise. Lead with answers, not reasoning.
  Full natural sentences, no AI-style framing.

## Project Topography

## Naming Conventions

## Patterns & Idioms

## Tooling & Commands

- Phase commits: `Phase N: <summary>`, whatever style other commits
  use.

## Field Notes
```

Fill every section. Ask before leaving one empty, except Field Notes
on a fresh repo, which starts as "None yet."

200-line cap. Near the limit → consolidate rather than append. Every
skill loads this file, so its length is paid on every run.

### Step 6: Offer the Catalog

`.state/catalog.md` exists → skip this step. Otherwise ask once:
"Catalog this repo? Skills will save short entries as they work, and
`catalog` can find them later from any folder." Then STOP.

Write the answer, so nobody asks again. `id` is the one word from the
folder name that people would say aloud, in lowercase. A no gets the
same file with `catalog: off`:

```text
# Catalog: [folder name]

catalog: on
id: [short name]
next: e1
```

Then recommend `scope`, or `fast` for small tasks.
