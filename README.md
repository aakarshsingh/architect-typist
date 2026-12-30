# The Architect-Typist Workflow

Model and tool agnostic agentic coding.

You decide. The AI builds.

A disciplined pipeline for shipping features with AI agents.
The human stays in the architect seat, setting direction, making
decisions, owning every commit. The AI is the typist: fast, capable,
but never in charge.

All state is local. All decisions are human. All commits are
human-authorized.

Model-agnostic. Tool-agnostic. Language-agnostic. Framework-agnostic.

**New here?** Go to the [Quick Start](#quick-start), or see the whole
workflow on a real project in the [walkthrough](docs/tech-talk/README.md).

---

## Why I Built This

I started out coding with AI agents the way most people do: blindly,
with no real plan and no shared context. It felt fast at first. Then,
quite soon, I was out of the loop. The agent was producing code I
hadn't decided on and couldn't follow, and every change made it
harder to steer. Getting back in control was a struggle, and in the
end I removed all of it and started over.

This workflow is what I built afterwards, from scratch, to make sure
that never happens again. I plan before the agent types. The context
lives in files I can read. The work moves in short steps I can check.
Later I found that a lot of people have been converging on similar
ideas, which you'll find under
[Related Approaches](#related-approaches).

---

## Philosophy

AI agents can write code faster than anyone can read it. That is the
opportunity, and it is also the problem. Speed only helps if you still
understand, and still own, what ends up in your repo.

This workflow rests on four ideas.

**You stay in control.** The agent is a capable typist, not a decision
maker. You set the scope, choose the design, approve every plan and
every phase, and own every commit. Nothing moves forward because the
agent decided it should.

**You drive with context, not prompts.** An agent is only as good as
what it knows. Instead of re-explaining yourself in every chat, the
context lives in plain files: conventions, requirements, design
decisions, the plan, and field notes. You can read them, edit them,
and hand them to any tool. The agent works from the same page you do,
and you can always see what that page says.

**Trust comes from checks, not magic.** The agent is never a black
box. Every phase names its target files and how it will be verified.
Self-audits and the Definition of Done (DoD) are ticked only with evidence:
a command's output, a test, or a line of code. When the work drifts
from the plan, the agent stops and tells you instead of quietly
working around it. That is what lets you trust the output without
rereading every line with suspicion. You trust it because you can see
what was checked, and you stay honest about what wasn't.

**Short bursts, never long runs.** Letting an agent run long and
unattended is the surest way to lose control. Work moves in small
phases, each one verified and approved before the next begins. One
phase per session keeps the context fresh and the diff small enough
to actually read. If something goes wrong, you lose one phase, not a
week. For a large plan you already trust, `drive` runs a range you
approve up front. Each phase still gets a fresh agent, a second check,
and its own commit, and the run stops the moment it needs you.

### Comprehension Debt

When code arrives faster than understanding, a new kind of debt builds
up: code that works, but that nobody on the team can explain. It
doesn't show up in a linter or a test run. It shows up later, during an
incident, a refactor, or a handover, when someone has to reason about
code that no person ever really held in their head.

The workflow pays this down as it goes. The decisions are yours before
any code exists, so the shape of the work is yours too. Each phase is
small enough to actually review. And when you need to catch up,
`explain` builds a mental model from small pieces up to the big
picture, while `ask` answers questions straight from the code, with
references and an honest "I don't know" when that is the truth.

### Critical Thinking

Guarding the agent isn't the same as challenging yourself. It's
easy to slide from owning the work to accepting whatever the agent
recommends, one reasonable step at a time. Three experimental
skills push back: `challenge` questions your architecture before you
commit to it, `defend` checks that you understand what you shipped,
and `practice` helps you actually learn the stack you're building
on. The why, the research, and how to use them are in
[Critical Thinking](docs/critical-thinking.md).

### What It Isn't

It isn't a brake on speed. The agent still writes the code, and it
writes it fast. Ceremony scales with the work: a one-line fix goes
through `fast`, and a feature goes through the full pipeline. The goal
isn't to slow the agent down. It's to keep you in the loop at the
moments that matter.

---

## What It Fixes

AI agents are powerful but not accountable. They optimize for
completion, not correctness. Without structure, they silently drift
from the plan, skip edge cases, and ship code that looks right but
isn't.

This workflow fixes three failure modes:

**Context death.** Sessions expire. Windows close. Token limits
truncate history. `.state/` files survive all of it. The agent
rebuilds understanding from files, never from conversation memory.

**Compounding errors.** One large session is fragile. One mistake
cascades into everything after it. Phased execution bounds the
blast radius: each phase is independently verifiable. If something
breaks, you lose one phase of work, not all of it.

**Silent drift.** Agents don't stop when they're wrong. They work
around problems. Human gates at every phase boundary force
engagement with the actual output. Divergence detection makes
drift visible, cheap, and fixable.

---

## Quick Start

### 1. Add the skills

**Claude Code, as a plugin:**
```
/plugin install architect-typist --marketplace aakarshsingh/architect-typist
```

That works in Claude Code 2.1.275 or later. On older versions:

```
/plugin marketplace add aakarshsingh/architect-typist
/plugin install architect-typist@architect-typist
```

- Descriptions start with the slot, `P1` to `P8` for the pipeline
  and `U1` and up for utilities, so the `/` menu shows the order.
- Auto-update is off by default for third-party marketplaces. Turn
  it on under `/plugin`, then Marketplaces, or run
  `claude plugin update architect-typist@architect-typist`. Updates
  arrive when a release bumps the plugin version.
- Installed with `scripts/sync-skills.sh` before? See
  [MIGRATING.md](MIGRATING.md).

**Claude Code, with your own command names:**
```bash
git clone https://github.com/aakarshsingh/architect-typist.git
cd architect-typist
scripts/sync-skills.sh
```

The script installs every `skills/<slug>/SKILL.md` into
`~/.claude/skills/` as `as-<slot>-<slug>/SKILL.md`, where `<slot>`
comes from the skill's `metadata.slot`. It rewrites the frontmatter
`name:` to match the folder, so commands are `/as-p1-init`,
`/as-u4-roadmap`, and so on.

- Re-run after every pull or edit. `skills/` is the source of truth.
  Edits made to installed copies are overwritten.
- Removed or renamed skills are reported as `stale`. Delete those
  folders by hand.
- Options: `scripts/sync-skills.sh <dest>` installs elsewhere, such
  as a project's `.claude/skills`. `SKILL_PREFIX=xx` changes the
  prefix.
- Windows: run it from Git Bash or WSL.
- Use the plugin or the script, not both. Both load, so every skill
  would show up twice.

**OpenAI Codex, as a plugin:**
```bash
codex plugin marketplace add aakarshsingh/architect-typist
codex plugin add architect-typist@architect-typist
```

- Start a new session afterwards. `codex plugin list` should show the
  plugin as installed and enabled.
- Skills start with `$`, not `/`. Type `$` or run `/skills` to pick
  one from a list.
- Name the skill you want. By default Codex shows the model skill
  names without their descriptions, so it's less likely to pick the
  right one by itself. To include descriptions, add this to
  `~/.codex/config.toml`:
  ```toml
  [features]
  omit_skill_descriptions = false
  ```
- To update, run
  `codex plugin marketplace upgrade architect-typist`. It refreshes
  the installed plugin too.
- Prefer slot-prefixed names, such as `$as-p2-scope`? Run
  `scripts/sync-skills.sh ~/.agents/skills` from a clone of this repo
  instead of installing the plugin.
- Tested on Codex CLI 0.180.0 on Windows with `codex exec`: install,
  update, `init`, a `scope` that saves to the catalog, and a two-phase
  `drive` with real tests and commits. The interactive CLI, the
  desktop app, and the other skills haven't been tested there yet.

**Google Antigravity, as a plugin:**
```bash
agy plugin install https://github.com/aakarshsingh/architect-typist
```

- Installs all 22 skills globally under `~/.gemini/config/plugins/`
  from `.antigravity-plugin/plugin.json`.
- Manage or toggle the bundle from the Plugins page in Antigravity,
  or check it with `agy plugin list`.
- To update, close the Antigravity app, then run the same install
  command again. `agy` has no update command. Reinstalling replaces
  the installed copy, and `agy plugin list` shows the new version.
- To install from a local clone, pass its path instead of the URL.
- Antigravity syncs only Marketplace plugins to remote agents on the
  web. This plugin isn't in the Marketplace, so install it on each
  machine.
- To load live edits from a local clone without reinstalling, point
  `~/.gemini/config/skills.json` at this repo's `skills/` directory.
- Prefer slot-prefixed names? Run
  `scripts/sync-skills.sh ~/.gemini/config/skills` from a clone.

**Any other agent:**
The skills are plain markdown. Load `skills/*/SKILL.md` however your
tool supports persistent instructions: system prompts, context files,
or paste. `metadata.slot` is safe to ignore.

### 2. Know what to type

| How you installed it | What you type |
|----------------------|---------------|
| Claude Code plugin | `/architect-typist:scope` |
| OpenAI Codex plugin | `$architect-typist:scope` |
| Google Antigravity plugin | `/architect-typist:scope` |
| Sync script | `/as-p2-scope`, or `$as-p2-scope` in Codex |

The rest of these docs use the plain skill name, such as `scope`. Type
it in the form your tool needs.

**Use the full form, not a short one like `/ship`.** Your tool may
have its own command with that name:

- **Claude Code:** `/init`, `/plan`, `/design`, `/review`, `/fast`,
  `/artifacts`, and `/ship` are all taken. Its `/ship` commits and
  pushes your work, which the `ship` skill here never does unasked.
- **OpenAI Codex:** `/init`, `/plan`, `/review`, and `/fast` are taken.
- **Google Antigravity:** `/plan` is taken, and short names don't
  reach these skills.

### 3. Initialize

Once per repo:

```
/architect-typist:init
```

The agent scans your repo, asks questions, and writes
`.state/conventions.md`.

### 4. Build something

```
/architect-typist:scope for this task: add rate limiting to the API
```

Approve the result, then run `design`, `plan`, `execute`, and `ship`
in that order. Each one stops for your approval and tells you what
comes next. `execute` builds one phase, so run it once per phase, in a
new session each time. The files in `.state/` carry the context over.

For a one-line fix, skip all of that and use `fast`.

---

## The Pipeline

Twenty-two skills. Eight form the core pipeline. Eleven are utilities
you reach for when you need them. Three are experimental critical
thinking skills.

```
init  →  scope  →  design  →  plan  →  execute  →  ship
                                   ↑         ↑
                      pivot (escape hatch)   drive (runs a range of phases)
```

Each pipeline skill reads from `.state/`, does its job, writes back
to `.state/`, and waits for the architect to approve before the next
skill runs.

```mermaid
flowchart TD
    START([Enter Repository]) --> INIT[init]
    INIT -->|conventions.md| SCOPE[scope]
    SCOPE -->|requirements.md| DESIGN[design]
    DESIGN -->|architecture_decisions.md| PLAN[plan]
    PLAN -->|execution_plan.md| EXEC[execute]

    EXEC --> AUDIT{Self-Audit\nPass?}
    AUDIT -->|Yes| DONE{More\nPhases?}
    AUDIT -->|Divergence| PIVOT_Q{Architect\nDecision}

    DONE -->|Yes: new session,<br/>or drive starts a fresh agent| EXEC
    DONE -->|No| SHIP[ship]

    PIVOT_Q -->|Adjust in-place| EXEC
    PIVOT_Q -->|Replan| PIVOT[pivot]
    PIVOT_Q -->|Restart design| DESIGN

    PIVOT --> EXEC

    SHIP --> ARCHIVE([Archive + Commit])
```

### Pipeline Skills

| # | Skill | What it does | Produces |
|---|-------|-------------|----------|
| P1 | [init](skills/init/SKILL.md) | Enter the repo, learn conventions | `conventions.md` |
| P2 | [scope](skills/scope/SKILL.md) | Debate and define what to build | `requirements.md` |
| P3 | [design](skills/design/SKILL.md) | Architect the solution, choose test strategy | `architecture_decisions.md` |
| P4 | [plan](skills/plan/SKILL.md) | Break work into phased vertical slices | `execution_plan.md` |
| P5 | [execute](skills/execute/SKILL.md) | Build one phase, verify, self-audit | Code + updated plan |
| P6 | [ship](skills/ship/SKILL.md) | Verify DoD, archive state, prepare commit | Archive + staged changes |
| P7 | [pivot](skills/pivot/SKILL.md) | Replan when direction changes | Updated planning state |
| P8 | [drive](skills/drive/SKILL.md) | Run a range of phases through `execute`, one fresh agent each | One commit and report per phase |

### Running Several Phases

`execute` builds one phase and waits. For a large plan, approve a
range once and let `drive` work through it:

```
/architect-typist:drive phases 1 to 8
```

For each phase it starts a fresh agent on `execute`, reruns the checks
itself, commits as `Phase N: <summary>`, posts a report, and starts
the next one. It never pushes. It stops and asks you when:

1. Something fails: a build, a check, a commit, or the agent itself.
2. The work diverges from the plan.
3. A design decision is needed.
4. The 3-Strike Rule triggers.
5. There is manual work or a check only you can do.

It handles one kind of divergence itself: a small, obvious fix in a
file missing from the phase's target list. It adds the file to the
plan, and the report says so.

A permission prompt from your tool, a usage limit, or a closed
session can also interrupt a run. Run `drive` again and it continues
from the plan. A half-finished phase is reported first.

### Utility Skills

Use these anytime, inside or outside the pipeline.

| Skill | What it does |
|-------|-------------|
| [orient](skills/orient/SKILL.md) | Get your bearings in an existing workspace |
| [fast](skills/fast/SKILL.md) | Fast path for trivial tasks or exploratory spikes |
| [review](skills/review/SKILL.md) | Independent code review with verified, ranked findings |
| [roadmap](skills/roadmap/SKILL.md) | Quick estimates, or epic planning into sized issues with optional GitHub publish |
| [triage](skills/triage/SKILL.md) | Read-only incident triage and bounded repo risk scanning |
| [artifacts](skills/artifacts/SKILL.md) | Draft PRs, team updates, and documents |
| [forge](skills/forge/SKILL.md) | Turn a rough skill idea into a proper skill |
| [maintain](skills/maintain/SKILL.md) | Run structured maintenance on existing skills |
| [explain](skills/explain/SKILL.md) | Mental model of code, completed work, or a plan, built in small chunks |
| [ask](skills/ask/SKILL.md) | Conversational repo Q&A, answered from the code |
| [catalog](skills/catalog/SKILL.md) | Find where you left off across all your projects, and get a prompt to continue |

### Finding Your Work Again

Sessions crash, fill up, and get forgotten, often before anything is
written to the main `.state/` files. `catalog` keeps a short, dated
record of what was decided, what's still open, and what comes next, so
you can ask "where was I with the login work?" weeks later.

1. **Set it up once.** Run `catalog setup`. It lists the projects that
   have a `.state/` folder and asks which ones to include. It opens
   none of their files before you say "go".
2. **Work as usual.** The planning, building, review, and triage
   skills save an entry when something changes: a decision, a verified
   phase, a finding, or a loose end.
3. **Ask from anywhere.** Start your agent in
   `~/.architect-typist/catalog/` and ask for an overview, your open
   items, or a topic.
4. **Pick one.** You get the folder to open and a prompt to paste.
   `catalog` never restarts work itself.

An entry has an ID, such as `c1-shop-e3`: workspace 1, called `shop`,
entry 3. "c1 e3" is enough when you ask.

- `catalog save` records the current item from any session.
- `catalog close` closes what's finished and shows the proof.
  Unfinished work stays open, with what's left.
- `catalog off` stops it for one project or for all of them.

**It's opt-in and local.** A project without `.state/catalog.md` is
never recorded. A project that's off isn't read or searched. Past
session logs are searched only when you ask. An entry is a pointer,
not an approval: the files in `.state/` stay the source of truth.

It's still an agent following instructions, so a save can be missed.
In a 20-turn test session on Claude Sonnet 5.6, it saved on all 12
turns that needed it and on none of the other 8.

### Critical Thinking Skills

Experimental. They know the core workflow, but the core workflow
never calls them. `orient` suggests them, and "stop nudges" turns
that off per project. See [Critical Thinking](docs/critical-thinking.md).

| Skill | What it does |
|-------|-------------|
| [challenge](skills/challenge/SKILL.md) | Pressure-tests your idea or architecture, one question at a time |
| [defend](skills/defend/SKILL.md) | Checks you understand finished work, three questions at most |
| [practice](skills/practice/SKILL.md) | Learn or revise any topic by doing, in small blocks |

### Who Does the Thinking

Five skills deal with understanding. They differ in direction.

| Skill | Who talks | Job |
|-------|-----------|-----|
| `explain` | Agent → you | Builds a mental model of code, a change, or a plan for you |
| `ask` | You ask, agent answers | Q&A grounded in the code |
| `defend` | You → agent | You explain your change; it checks whether you understand it |
| `challenge` | Agent asks, you answer | Pushes on your architecture before you commit to it |
| `practice` | Back and forth | You learn or revise a concept by doing |

---

## How It Works

The pipeline is a conversation between two roles. The boundary is
strict.

```mermaid
sequenceDiagram
    participant A as Architect (Human)
    participant T as Typist (AI Agent)
    participant S as .state/

    Note over A,S: init
    A->>T: Enter this repo
    T->>T: Scan topography
    T->>A: Questions
    A->>T: Answers
    T->>S: conventions.md

    Note over A,S: scope
    A->>T: I want to build [feature]
    T->>A: Targeted questions
    A->>T: Scope decisions
    T->>S: requirements.md

    Note over A,S: design
    T->>T: Scan test infrastructure
    T->>A: Architecture draft + test options
    A->>T: Revisions > Approved
    T->>S: architecture_decisions.md

    Note over A,S: plan
    T->>A: Proposed execution plan
    A->>T: Adjust phase boundaries
    T->>S: execution_plan.md

    Note over A,S: execute (one phase per session)
    A->>T: New session > execute
    T->>S: Read all state
    T->>T: Implement + TDD + self-audit
    alt Divergence
        T->>A: STOP - divergence report
        A->>T: Adjust / pivot / override
    end
    T->>S: Update execution_plan.md
    T->>A: Staged files + completion report

    opt drive (an approved range)
        A->>T: Run phases 1 to N
        loop Each phase, fresh agent
            T->>T: execute + recheck + commit
            T->>A: Phase report, or STOP and ask
        end
    end

    Note over A,S: ship
    T->>T: Verify DoD, run full suite
    T->>A: Diff summary + PR draft
    T->>S: Archive
    A->>T: Commit + push
```

### Who Owns What

| Action | Architect | Typist |
|--------|:---------:|:------:|
| Set direction and scope | **owns** | asks questions |
| Make architecture decisions | **owns** | proposes options |
| Approve designs and plans | **owns** | waits |
| Write code | reviews | **owns** |
| Run verification | reviews output | **owns** |
| Self-audit against the plan | reviews honestly | **owns** |
| Detect divergence and stop | can also catch | **owns** |
| Decide to pivot or continue | **owns** | recommends |
| Commit, push, create PR | **owns** | only when asked |

---

## .state/

Everything the agent needs to know lives in `.state/` at the repo
root. It survives context window wipes, session restarts, and tool
switches. The agent reads these files to rebuild understanding. It
never relies on conversation history.

| File | Written By | Read By | Purpose |
|------|------------|---------|---------|
| `resume.md` | Pipeline skills, `roadmap`, `maintain` | `orient`, then owning skill | Session handoff bookmark |
| `conventions.md` | `init` | All skills | Conventions and field notes |
| `requirements.md` | `scope` | `design` through `ship` | Approved scope and DoD |
| `architecture_decisions.md` | `design` | `plan` through `ship` | Approved technical design |
| `execution_plan.md` | `plan`, `execute`, `pivot`, `drive` | `execute`, `drive`, `ship`, `pivot` | Phase-by-phase state, Draft or Approved |
| `roadmap.md` | `roadmap` | `roadmap`, `orient` | Approach, issue breakdown, optional GitHub numbers |
| `learning.md` | `practice`, `defend`, `challenge`, `orient` | The same four | Learning journal and nudge opt-out |
| `catalog.md` | `catalog`, `init`, and the skills that do work | `catalog` | Dated entries for finding work later. Optional |
| `maintain/` | `maintain` | `maintain` | Maintenance campaign memory |
| `archive/` | `ship` | Human reference | Completed work history |

### What Gets Committed

| File | Git? | Why |
|------|:----:|-----|
| `conventions.md` | **Yes** | Team-shared knowledge |
| `maintain/` | **Yes** | Repo-tracked maintenance memory |
| Everything else | No | Ephemeral or local-only |

```gitignore
.state/*
!.state/conventions.md
!.state/maintain/
!.state/maintain/**
```

---

## Guardrails

These aren't suggestions. They're embedded in the skills and enforced
by the agent.

**One phase at a time.** No parallel execution. The architect
approves before the next phase starts, or approves a range up front
for `drive`.

**Approved plans only.** `plan` and `pivot` write plans as Draft.
`execute` and `drive` refuse to run until the architect approves.

**Evidence, not claims.** Self-audit items and Definition of Done
items are ticked only with evidence: command output, a test, or
`file:line`.

**3-Strike Rule.** After three consecutive failed attempts to make a
check pass, the agent stops, documents the error, and waits. A test
that is meant to fail first doesn't count. No brute-forcing.

**Honest Failure.** Declaring a phase FAILED is a success. The agent
caught the problem before it compounded. Hiding mistakes is the
actual failure.

**Divergence Detection.** If implementation drifts from the plan, the
agent stops and reports. It never self-corrects silently.

**Clean Baseline.** `execute` runs the build before changing
anything. A broken starting point is reported, not built on.

**Protected Plan.** During execution the agent can only update the
current phase's status and record. Rewriting the plan to match the
code counts as drift.

**Commit per Phase.** Phase commits read `Phase N: <summary>`, even in
a project whose other commits use another style. `drive` commits each
phase it has rechecked. `execute` commits only when you ask. Neither
pushes on its own.

**Targeted Staging.** Explicit file paths only. No `git add .`.

**200-Line Conventions Cap.** The conventions file consolidates
rather than growing unbounded.

### Action Authority

| Action | Authority |
|--------|-----------|
| Read files | Autonomous |
| Write code to target files | Autonomous (current phase only) |
| Run build/test/lint | Autonomous |
| Stage files (explicit paths) | Autonomous |
| Append to conventions | Autonomous (200-line cap) |
| Update execution plan | Autonomous (status + audit) |
| Commit / Push / Create PR | **Delegated** (only when asked. A `drive` range covers phase commits, never a push) |
| Create or delete branches | **Delegated** (only when asked) |
| Create GitHub issues | **Delegated** (`roadmap`, after approval) |
| Touch files outside target list | **Prohibited** (triggers divergence. `drive` may add a small, obvious one and report it) |
| Advance to next phase | **Prohibited** without approval (each phase, or a `drive` range up front) |
| Self-correct a divergence | **Prohibited** (must stop and report) |
| 4th fix attempt after 3-Strike | **Prohibited** (must stop and wait) |

---

## When Things Go Wrong

```mermaid
flowchart TD
    DETECT[Divergence detected] --> ASSESS{How deep?}

    ASSESS -->|Contained to<br/>current phase| FIX[Adjust in-place<br/>Continue execute]

    ASSESS -->|Multiple phases<br/>affected| PIVOT[Invoke pivot]
    PIVOT --> AMEND{Completed phases<br/>need fixing?}
    AMEND -->|Yes| APHASE[Amend phases: 1A, 2A...]
    AMEND -->|No| REDESIGN[Redesign remaining]
    APHASE --> RESEQ[Resequence plan]
    REDESIGN --> RESEQ
    RESEQ --> APPROVE[Architect approves]
    APPROVE --> EXEC[Resume execute]

    ASSESS -->|Fundamental<br/>approach wrong| RESTART[Restart from design]
    RESTART --> EXEC
```

---

## Commands

These are skill names with their arguments. See
[Know what to type](#2-know-what-to-type) for the form your tool needs.

### Core Pipeline

Run these in order. Each one feeds the next.

| Skill | What happens |
|-------|-------------|
| `init` | Scans repo, writes `conventions.md` |
| `scope for: [describe task]` | Debates scope, writes `requirements.md` |
| `design` | Drafts architecture, writes `architecture_decisions.md` |
| `plan` | Breaks into phases, writes `execution_plan.md` |
| `execute` | Builds next pending phase (one per session) |
| `ship` | Verifies DoD, archives state, stages commit |
| `pivot because [reason]` | Replans when direction changes |
| `drive phases [A] to [B]` | Runs a range through `execute`, with a check, commit, and report per phase |

### Utilities

Use anytime.

| Skill | What happens |
|-------|-------------|
| `orient` | Reads `.state/`, reports where you are |
| `fast [task]` | Fast path for trivial tasks or spikes |
| `review` | Reviews staged, unstaged, or branch diff |
| `roadmap [task or goal]` | Quick estimate, or plans an epic into sized issues |
| `triage [symptom or area]` | Diagnoses an issue or scans repo risks, read-only |
| `artifacts [type]` | Drafts a PR, update, or document |
| `forge on [draft]` | Audits and rewrites a rough skill |
| `maintain on [feedback]` | Runs maintenance on existing skills |
| `explain [code, branch, or plan]` | Explains in small illustrated chunks, read-only |
| `ask [question]` | Answers repo questions from the code, read-only |
| `catalog [question]` | Finds work across your projects, and returns a prompt to continue it |
| `catalog save` or `catalog close` | Records the current item, or closes it with proof |
| `catalog setup`, `on`, or `off` | Chooses which projects are included |

### Critical Thinking

Experimental. The optional context header `stage= work= seen=` tells
the skill where you are. Leave it out and it infers, then confirms.

| Skill | What happens |
|-------|-------------|
| `challenge stage=design work=[name] seen=no` | You sketch, it pushes, one question at a time |
| `defend stage=closeout work=[name]` | Up to three questions on the real code |
| `practice [topic]` or `practice this project` | A learning session in small blocks |

### Habits

- Follow the pipeline in order.
- Run `execute` repeatedly, one phase per session, or `drive` for a
  range you've already approved.
- Use `pivot` instead of silently changing direction.
- Use `orient` when returning to a repo with existing `.state/`.
- Use `catalog` when you don't remember which repo, or what was left.
- Use `fast` for small tasks that don't need full planning.
- Use `roadmap` when unsure whether a task is trivial or large.
- Use `ask` or `explain` to understand code without starting work.
- Use `challenge` before a design, `defend` after a phase, and
  `practice` whenever you want to learn the stack for real.

---

## See It In Action

The [tech talk](docs/tech-talk/README.md) walks through the entire
pipeline on a real codebase
([bill-splitter](https://github.com/aakarshsingh/bill-splitter)).
Four features go from empty `.state/` to shipped PR, with mocked
outputs for every pipeline skill along the way.

What it covers:

- Every pipeline skill, init through ship, with full output artifacts
- Session resume: the architect steps away mid-project, returns hours
  later, and the agent picks up with zero context loss
- A near-divergence caught by self-audit and deferred to a later phase
- A post-execution pivot where the architect finds UX problems and the
  agent generates a surgical amend phase
- Field notes discovered, tracked, and resolved across phases
- The release planned beforehand with `roadmap`, as sized GitHub
  issues
- A teammate getting up to speed afterwards with `explain` and `ask`

---

## Related Approaches

I built this from scratch, out of my own frustration. Since then, many
people have converged on similar shapes, which is reassuring. Here's
how they line up.

| Approach | Core idea | In this workflow |
|----------|-----------|------------------|
| Spec-driven development: [GitHub Spec Kit](https://github.github.com/spec-kit/), Kiro | Write the spec before the code: constitution or steering, then spec, plan, tasks | `conventions.md`, `requirements.md`, `architecture_decisions.md`, `execution_plan.md` |
| [Research, Plan, Implement](https://github.com/humanlayer/advanced-context-engineering-for-coding-agents) | Compact each phase into an artifact to keep context small | `design` reads the code, `plan` compacts it, `execute` starts fresh each phase |
| [Long-running agent harnesses](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) | Progress file, one feature per session, verify before declaring done | `execution_plan.md`, `resume.md`, one phase per session, evidence on every tick |
| [Context engineering](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents) | Context is a finite budget. Keep notes outside the window. | `.state/` is the memory. Sessions are disposable. |
| [Explore, plan, code, commit](https://code.claude.com/docs/en/best-practices) | Plan when the change is uncertain. Skip it when the diff fits in one sentence. | Full pipeline vs `fast` |
| [Comprehension debt](https://www.oreilly.com/radar/comprehension-debt-the-hidden-cost-of-ai-generated-code/) | Code nobody understands is a hidden cost that breeds false confidence | `explain`, `ask`, small reviewable phases |

Where this workflow differs:

- **Authority, not just artifacts.** Spec tools center the spec. This
  workflow centers who decides. Every gate is a human approval, and
  the agent never commits unless you asked it to.
- **Drift stops the work.** A
  [common critique of spec-driven tools](https://www.martinfowler.com/articles/exploring-gen-ai/sdd-3-tools.html)
  is that agents ignore the spec anyway, which gives a false sense of
  control. Here, divergence from the plan is a hard stop with a
  report, not something to discover in review.
- **Ceremony scales.** A heavy spec process on a small bug is a
  sledgehammer on a nut. `roadmap` sizes the work first, and `fast`
  handles anything you could describe in one sentence.
- **Specs are working documents, not the source.** Requirements,
  design, and plan are archived after ship. Only conventions persist
  and evolve. The code stays the source of truth.
- **Understanding is built in.** Passing tests isn't the same as
  understanding. `explain` and `ask` rebuild it on demand, and
  `defend`, `challenge`, and `practice` make you produce it.
- **No dependencies.** Plain markdown, any model, any agent.
  Plugins exist for Claude Code, OpenAI Codex, and Google Antigravity,
  and a sync script handles custom prefixes, but the skills work
  anywhere you can load instructions.

---

## FAQ

**Can I skip phases?**
Yes. Hand-write `requirements.md` and jump to `plan`. The skills
communicate through files, not conversation.

**When should I use `fast` instead of the full pipeline?**
Single bug fix, config change, narrow refactor, small test addition.
If it touches more than two files or needs a design decision, use the
pipeline.

**When should I use `roadmap`?**
Before any task where you're unsure whether it's trivial or large,
use quick estimate mode. Its size maps to a motion: fast path, spike,
or full pipeline. For an epic or milestone, roadmap mode breaks the
work into sized issues in `.state/roadmap.md`, with optional GitHub
publishing via `gh`. Each issue then enters the pipeline on its own.

**`ask` or `explain`?**
`ask` answers specific questions, one at a time. `explain` walks
through a whole area, change, or plan, building up to the big
picture. Both are read-only.

**`orient` or `catalog`?**
`orient` explains the repo you're in. `catalog` finds the work,
whichever repo it's in, and gives you the prompt to continue it.

**Can I use multiple AI tools?**
Yes. `.state/` is plain markdown. Start with Claude, continue with
Cursor, finish with whatever. The files carry the state.

**`execute` or `drive`?**
`execute` when you want to look at each phase before the next one.
`drive` when the plan is solid and long. For a hands-off run, give
phases checks a command can prove, because a `Manual:` check pauses
it.

**Context window filled up?**
New session, re-invoke `execute`. The files are the continuity
mechanism.

**Disagree with the self-audit?**
You're the architect. Override anything.

**Team use?**
`conventions.md` is committed and shared. Execution state stays
local to each developer.

---

## Project Structure

```
README.md
MIGRATING.md           Move from the sync script to the plugin
.agents/plugins/
  marketplace.json     Lets OpenAI Codex add the repo as a marketplace
.antigravity-plugin/
  plugin.json          Google Antigravity plugin manifest
assets/
  logo.png             Plugin icon for Google Antigravity and OpenAI Codex
.claude-plugin/
  plugin.json          Claude Code plugin manifest, name and version
  marketplace.json     Lets the repo be added as a marketplace
.codex-plugin/
  plugin.json          OpenAI Codex plugin manifest
docs/
  cheatsheet.md        Quick reference for all 22 skills
  critical-thinking.md Why and how the workflow challenges you
  tech-talk/           Full pipeline walkthrough with mocked outputs
evals/                 Behavior tests for the skills, with a baseline
scripts/
  check-skills.sh      Check frontmatter, shared blocks, and style
  sync-skills.sh       Install skills under your own command names
skills/                Each skill is <slug>/SKILL.md
  Pipeline
  init/                P1   enter repo, learn conventions
  scope/               P2   define what to build
  design/              P3   architect the solution
  plan/                P4   break into phases
  execute/             P5   build one phase
  ship/                P6   close the cycle
  pivot/               P7   replan when needed
  drive/               P8   run a range of phases

  Utilities
  orient/              U1   get your bearings
  fast/                U2   fast path or spike
  review/              U3   code review
  roadmap/             U4   estimates and issue breakdown
  triage/              U5   incident triage
  artifacts/           U6   draft PRs and updates
  forge/               U7   create new skills
  maintain/            U8   improve existing skills
  explain/             U9   chunked explanations
  ask/                 U10  repo Q&A
  catalog/             U14  find work across projects

  Critical thinking, experimental
  challenge/           U11  pressure-test the architecture
  defend/              U12  explain your change back
  practice/            U13  learn by doing
```
