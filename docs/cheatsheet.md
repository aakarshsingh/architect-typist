# Architect-Typist Cheatsheet

Quick reference for all 22 skills. Full docs in each skill file.

| How you installed it | What you type |
|----------------------|---------------|
| Claude Code plugin | `/architect-typist:scope` |
| OpenAI Codex plugin | `$architect-typist:scope` |
| Google Antigravity plugin | `/architect-typist:scope` |
| Sync script | `/as-p2-scope`, or `$as-p2-scope` in Codex |

Below uses plain names, such as `scope`. Always type the full form.
Short ones can run your tool's own command instead: `/init`, `/plan`,
`/design`, `/review`, `/fast`, `/artifacts`, and `/ship` in Claude
Code, `/init`, `/plan`, `/review`, and `/fast` in Codex, and `/plan` in
Antigravity. Claude Code's `/ship` commits and pushes.

---

## The Rule

Human decides. Agent builds. One approval at a time.

---

## Core Pipeline

Run these in order. Each feeds the next. Each waits for architect
approval before the next starts.

```
init → scope → design → plan → execute → ship
                                  ↑
                               pivot (when needed)
                               drive (runs execute over a range)
```

| Skill | Input | Output |
|-------|-------|--------|
| `init` | none | `.state/conventions.md` |
| `scope for: [task]` | idea | `.state/requirements.md` |
| `design` | requirements | `.state/architecture_decisions.md` |
| `plan` | architecture | `.state/execution_plan.md` (Draft → Approved) |
| `execute` (new session each time) | execution plan | code + updated plan |
| `ship` | completed plan | archive + staged commit |
| `pivot because [reason]` | any pipeline state | updated planning state |
| `drive phases [A] to [B]` | approved plan | one commit and report per phase |

**Execute loops:** run `execute` once per session, once per phase.
New session each time. The `.state/` files carry the context.

**Or drive a range:** `drive phases 1 to 8` gives each phase a fresh
agent, reruns its checks, commits `Phase N: <summary>`, reports, and
starts the next. It never pushes.

| `drive` stops for | Also interrupted by |
|---|---|
| A failure | A permission prompt from your tool |
| A divergence, unless it's a small missing file | A usage limit |
| A design decision | A closed session or sleeping computer |
| The 3-Strike Rule | |
| Manual work or a manual check | |

Run `drive` again to continue from the plan.

---

## Utilities

Use anytime, inside or outside the pipeline.

| Skill | Use when |
|-------|----------|
| `orient` | Returning to an existing workspace |
| `fast [task]` | Task is trivial OR feasibility unknown |
| `review` | Code is written and needs a second look |
| `roadmap [task or goal]` | Not sure how big it is, or need an epic broken into sized issues |
| `triage [symptom or area]` | Something is broken, or need a bounded repo risk scan |
| `artifacts [type]` | Need a PR description, team update, or doc |
| `forge on [draft]` | Have a rough skill idea to formalize |
| `maintain on [feedback]` | Existing skill needs improvement |
| `explain [code, branch, or plan]` | Want a mental model, built up in small chunks |
| `ask [question]` | Want answers about the repo, grounded in code |
| `catalog [question]` | Don't remember where you left something, or what's open |

---

## Critical Thinking (experimental)

They know the pipeline, the pipeline never calls them. `orient`
suggests them; "stop nudges" turns that off per project. Optional
header: `stage= work= seen=`. Details in
[critical-thinking.md](critical-thinking.md).

| Skill | Who talks | Use when |
|-------|-----------|----------|
| `challenge stage=design work=[name] seen=no` | Agent asks, you answer | Before committing to a design |
| `defend stage=closeout work=[name]` | You → agent | After a phase or feature |
| `practice [topic]` | Back and forth | Learning or revising anything |

For contrast: `explain` is agent → you, `ask` is you ask, agent
answers.

---

## fast: Two Modes

**Fast Path:** you know what to do, skip formal docs:
- Good for: single bug fix, config change, narrow refactor, small test
- Not for: architecture changes, multi-file cross-cutting work

**Spike Path:** you don't know if it's feasible:
- Good for: POC, prototype, API exploration, viability check
- Not for: production implementation. Spike code is disposable until promoted.

Both modes require architect approval of the in-chat plan before code is written.

---

## catalog: Finding Work Again

| Say | What you get |
|-----|--------------|
| `catalog setup` | Choose which projects to include, once |
| `catalog` | The latest entry from each project |
| "Open items in [project]" | Open entries, checked against reality |
| "Where was I with [topic]?" | What happened, the current state, and the source |
| "Entry prompt for c1 e3" | The folder to open and a prompt to paste |
| `catalog save` | The current item is recorded |
| `catalog close` | Finished work is closed with proof, the rest stays open |
| `catalog off` | Stops it for one project, or for all |

Run the searches from `~/.architect-typist/catalog/`. Run `save` and
`close` in the project. Skills also save entries by themselves in
projects where it's on. It never restarts work, and never searches
past sessions unless you ask.

---

## .state/ Files

| File | Written by | Purpose |
|------|------------|---------|
| `conventions.md` | `init` | Repo conventions, patterns, commands |
| `requirements.md` | `scope` | Approved scope + Definition of Done |
| `architecture_decisions.md` | `design` | Technical design + test strategy |
| `execution_plan.md` | `plan`, `execute`, `pivot`, `drive` | Phased implementation plan |
| `resume.md` | pipeline, `roadmap`, `maintain` | Session handoff bookmark |
| `roadmap.md` | `roadmap` | Approach, issue breakdown, optional GitHub numbers |
| `learning.md` | `practice`, `defend`, `challenge`, `orient` | Learning journal, nudge opt-out |
| `catalog.md` | `catalog`, `init`, and the skills that do work | Dated entries for finding work later, optional |
| `maintain/` | `maintain` | Maintenance campaign memory |
| `archive/` | `ship` | Completed work history |

**Committed:** `conventions.md`, `maintain/`
**Local only:** everything else

```gitignore
.state/*
!.state/conventions.md
!.state/maintain/
!.state/maintain/**
```

---

## Guardrails

| Rule | What it means |
|------|--------------|
| One phase at a time | Architect approves before next phase starts, or approves a `drive` range up front |
| Approved plans only | `execute` and `drive` refuse a Draft plan |
| Clean baseline | `execute` runs the build before changing anything |
| Protected plan | Only the current phase's status and record change during execute |
| Evidence, not claims | Audit and DoD items ticked only with evidence |
| 3-Strike Rule | 3 consecutive failed attempts to make a check pass → stop, document, wait. No 4th attempt. Expected failures don't count. |
| Honest Failure | Declaring FAILED is success. Hiding mistakes is failure. |
| Divergence Detection | Any drift from plan → stop and report immediately |
| Targeted Staging | Explicit paths only. Never `git add .` |
| 200-line cap | `conventions.md` consolidates rather than grows |
| No silent git ops | No commit/push/PR without explicit ask. A `drive` range covers phase commits, never a push |
| Commit per phase | `Phase N: <summary>` |
| No silent issues | `roadmap` creates GitHub issues only after approval |

---

## Pivot Triggers

Invoke `pivot` when:
- Requirements changed mid-flight
- Architecture decision is wrong
- Completed phase has a defect
- External constraint discovered

**Deep pivot rule:** If more than 50% of completed phases need
amendment, the entire test strategy must change, or a new module or
service is introduced → recommend restarting from `design`. Architect
decides.

---

## Session Habits

1. Start `execute` in a fresh session every time. `drive` does this
   for you with a fresh agent per phase.
2. Closing mid-work? Ask the agent to pause. It writes `resume.md`,
   which points the next session to the right files.
3. Run `orient` when returning to a repo after time away. Not sure
   which repo → `catalog`.
4. Check context window usage before starting a large phase. If heavy,
   start fresh.
5. One skill, one job. Planning skills can share a session, but
   `execute` always starts in a fresh one.

---

## Quick Decision Guide

```
New to the workflow in this repo
  └─ init, once per repo

Returning after time away
  ├─ to this repo          → orient
  └─ which repo was it?    → catalog

New feature or non-trivial task
  └─ roadmap → how big?
        ├─ XS-S           → fast
        ├─ unknown        → fast (spike mode)
        ├─ M              → scope → design → plan → execute (×N) or drive → ship
        └─ L-XL           → roadmap (roadmap mode) → sized issues (optional GitHub) → one cycle each

Something is broken
  └─ triage → what's the likely cause?
        ├─ small fix      → fast
        └─ real fix       → pivot or core pipeline

Code is written, need a check
  └─ review

Need to understand code or a change
  ├─ specific question → ask
  └─ whole picture     → explain

Need to communicate what was built
  └─ artifacts

Rough skill idea
  └─ forge

Existing skill needs fixing
  └─ maintain

Think harder or learn by doing (experimental)
  ├─ pressure-test a design  → challenge
  ├─ verify you understand   → defend
  └─ learn a concept/stack   → practice
```
