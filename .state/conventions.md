# Conventions

- **Tone:** Be extremely concise. Lead with answers, not reasoning.
  Full natural sentences, no AI-style framing.

## Project Topography

- Standalone, docs-only repo. Markdown plus bash scripts. The
  repo root is a plugin for Claude Code, OpenAI Codex, and
  Antigravity, and is its own marketplace for the first two.
- `skills/<slug>/SKILL.md`: 22 skills, the source of truth.
  - Pipeline: init, scope, design, plan, execute, ship, pivot, drive.
  - Utilities: orient, fast, review, roadmap, triage, artifacts,
    forge, maintain, explain, ask, catalog.
  - Critical thinking, experimental: challenge, defend, practice.
- `.antigravity-plugin/`: `plugin.json` is the native Antigravity
  plugin manifest, with display metadata and suggested prompts.
- `.claude-plugin/`: `plugin.json` names the plugin
  `architect-typist` and holds the version. `marketplace.json` lists
  it with `"source": "./"`.
- `.codex-plugin/plugin.json`: Codex manifest, with display metadata.
  `.agents/plugins/marketplace.json` lists it for Codex, which would
  otherwise fall back to the `.claude-plugin/` files.
- `MIGRATING.md`: moving from the sync script to the plugin.
- `scripts/sync-skills.sh`: installs skills under custom names, the
  owner's route. Kept LF by `.gitattributes`, since CRLF breaks bash.
- `scripts/check-skills.sh`: checks frontmatter, shared blocks, line
  length, and em-dashes in every skill.
- `evals/`: behavior tests in the `claude plugin eval` format, plus
  `run-agy.sh` for Antigravity. `evals/README.md` has the baseline.
- `README.md`: Why I Built This, Philosophy, What It Fixes, install,
  pipeline and utility tables, `.state/` table, guardrails, commands,
  Related Approaches, FAQ, project structure.
- `docs/cheatsheet.md`: quick reference for all skills.
- `docs/critical-thinking.md`: ethos, research, and use of the
  critical thinking skills. Linked from the README.
- `docs/tech-talk/`: walkthrough on bill-splitter. `00`-`10` cover
  the pipeline, `11`-`13` cover roadmap, explain, and ask.
- `.state/`: local workflow state. Only `conventions.md` and
  `maintain/` are tracked, per `.gitignore`.
- `LICENSE`: MIT.

## Naming Conventions

- Skill files: `skills/<slug>/SKILL.md`, slug lowercase, one word.
- Frontmatter `name:` in the repo is the bare slug. `metadata.slot`
  is `pN` for pipeline or `uN` for utility, the next free number.
- `description` starts with the slot in capitals, such as `U4: `, and
  is double-quoted. Unquoted, the colon is invalid YAML.
- Plugin command: `/architect-typist:<slug>`, or `$` instead of `/` in
  Codex. Sync-installed name:
  `as-<slot>-<slug>`, such as `as-u4-roadmap`.
- Heading: `# Skill: <slug>`.
- Tech-talk files: `NN-<kebab-topic>.md`, zero-padded. Pipeline
  order first, then utilities appended.
- `.state/` files: snake_case, such as `execution_plan.md`. Maintain
  memory: `NN-<step>.md`.

## Patterns & Idioms

- Skill shape, documented in `forge`: frontmatter, `## Tone`,
  `## Output Style`, `## Purpose`, `## Inputs`, `## Outputs`, `## Outcome Contract`,
  `## Hard Rules`, shared blocks, `## Process` with `### Step N:`.
- `description`: what it does + "Use when ...". Siblings overlap →
  add "Not for X; use Y."
- Shared blocks must stay verbatim across skills:
  - `## Git Sync Rule`: init, orient, maintain. Skill exceptions go
    in a labeled paragraph after the "Why" line.
  - `## Question Rule`: design, forge, init, maintain, pivot, plan,
    roadmap, scope.
  - `## Resume Rule`: design, execute, init, maintain, pivot, plan,
    roadmap, scope, ship. execute and maintain add a skill-specific
    line.
  - `## Output Style`: every skill, right after `## Tone`. No word
    limits, by architect decision.
  - `## Hard Rules`: every skill. Last line: "User instructions
    override this skill."
  - `## Catalog Rule`: scope, design, plan, execute, drive, pivot,
    ship, fast, triage, review, roadmap, maintain. drive adds a
    labeled paragraph.
  - `## Reference Format`: ask, challenge, defend, explain, practice,
    review, roadmap, ship, triage. roadmap adds a labeled exception
    for GitHub issue bodies.
  - Critical thinking skills share, near-verbatim, a
    `## Context Header`, a `## Stage Map`, and the journal template.
    They use one question per turn instead of the Question Rule.
- Each hard rule gets a short reason. Models generalize from the why.
- Uppercase only for `STOP` and `NOT` at real gates. No shouted
  emphasis.
- Handoffs: "STOP and recommend `X`". Only orient runs `init` itself,
  and only drive spawns agents that run `execute`.
- Inline what a skill needs. Never "same as `execute`": skills load
  alone.
- Arrow shorthand for conditions: `X → do Y`.
- Checklists use `- [ ]`. Ticks need evidence.
- Report templates never hard-code a success heading. Literal models
  copy it even when a check didn't run. Use `[READY | BLOCKED]`.
- Prose: full natural sentences, no word limits. No filler,
  sycophancy, or parenthetical clauses. Citations in parentheses
  are fine.
- No em-dashes and no ` - ` standing in for one. Use `:` or a new
  sentence.
- Wrap prose at about 70 columns. Tables, code, and frontmatter are
  exempt.
- Model and tool agnostic, except roadmap's optional `gh` publish
  step and the Claude Code sync script. Subagent hints say "if your
  tool supports it". Parallel-read hints don't need it, because
  sequential reads still work.
- Diagrams: mermaid in README, ASCII in cheatsheet.

## Tooling & Commands

- No build or CI. Lint: `scripts/check-skills.sh`.
- Behavior tests: see `evals/README.md`. Run `--tag gate` before and
  after changing a stop rule or approval gate. Cases can't use a
  shell, because native Windows has no eval sandbox.
- Install: `scripts/sync-skills.sh [dest]`. Smoke test:
  `scripts/sync-skills.sh "$(mktemp -d)"`.
- Plugin check: `claude plugin validate .`, then
  `claude --plugin-dir .` to load it for one session. For
  Antigravity, run `agy plugin validate --strict .`. Codex has no
  validator: with `CODEX_HOME` set to an empty folder, add this clone
  as a marketplace, install, and look for 22 skills in
  `codex debug prompt-input hi`. No sign-in needed.
- Releases: bump `version` in `.claude-plugin/plugin.json`,
  `.codex-plugin/plugin.json`, and `.antigravity-plugin/plugin.json`.
  Claude Code users get no update until it changes.
- Em-dash check for docs: `grep -n "—" README.md docs/*.md`
- Standards source: commit 977e2d7 added the writing rules.
- Commits: `vN - <summary>` for releases, `chore: <summary>` for
  sweeps. Body: wrapped prose or `-` bullets.

## Field Notes

- **Ethos:** the README's four principles are the yardstick for
  every skill change. You stay in control. You drive with context.
  Trust comes from checks. Short bursts, never long runs.
- **Maintain campaigns:** closed campaigns live in
  `.state/maintain/<YYYY-MM-DD>-<slug>/`. The root holds only the
  active campaign. Closed campaigns are skipped during routine
  `orient` and `execute` runs, and can be read from
  `.state/maintain/<YYYY-MM-DD>-<slug>/` when investigating prior
  skill decisions or regressions. Promote durable lessons to Field
  Notes before closing a campaign. v4 closed 2026-10-28. Critical
  thinking closed 2026-11-05.
- **Live `.state/`:** active state files in `.state/` excluding
  `archive/`, `learning.md`, and closed dated `maintain/` subfolders.
- **Source of truth:** `skills/<slug>/SKILL.md`. Install with the
  plugin or the sync script. Don't edit installed copies by hand.
- **Doc sync:** when a skill's contract changes, update in the same
  change: `README.md`, `docs/cheatsheet.md`, and any caller/callee
  skills. Update `docs/tech-talk/` when an output format changes.
- **Tech-talk:** matches v8 as of 2026-12-22. 11-13 cover roadmap,
  explain, and ask. Update it when a skill's output format changes.
- **Verification:** commands or concrete manual checks, each with an
  expected outcome. Manual checks cover "no testing" projects.
- **Command names in docs:** plain names, such as `ship`, in tables and
  prose. The README and cheatsheet each hold one table with the form
  per tool. Never print `/ship` as ours: Claude Code's own `/ship`
  commits and pushes.
- **Future release, aliases:** `/atfast`-style shortcuts for the seven
  names Claude Code takes. Details in the v8.2 run log.
- **Catalog:** `.state/catalog.md` is an index, never approval. No
  file means no saving. Entries are saved before the reply, so a crash
  loses little. Never name entry IDs in commits or PRs.
- **Agent waits:** Codex doesn't wake the main agent when a phase agent
  finishes. `drive` picks wake or wait mode before it starts.
- **Slot u4:** reused by `roadmap` after `estimate` merged into it.
- **Plan Status:** `plan` and `pivot` write Draft. `execute` refuses
  anything not Approved.
- **Execute guards:** baseline build before changes. Only the current
  phase in the plan may change.
- **Phase commits:** `Phase N: <summary>` in projects that use the
  workflow. `drive` commits after its own recheck. `execute` commits
  only when asked. Neither pushes. The label wins over the commit
  style in a project's `conventions.md`: `init` once guessed "No
  prefix scheme" there, and `drive` followed it for ten commits.
- **Drive:** the architect approves a range up front. Its Small Fix
  Rule is the only exception to the target list.
- **Reports between tool calls:** Claude Code condenses text written
  between tool calls to a sentence, whatever the skill says. Text the
  architect must read goes in the last message of a turn. `drive`
  starts the next agent in the background, then ends the turn.
- **Ship archive:** `.state/archive/<YYYY-MM-DD>-<feature-slug>/`.
- **Critical thinking, one-way:** challenge, defend, and practice
  know the core workflow. No core skill references them. `orient`
  is the only exception, with default-on nudges and a per-project
  opt-out.
- **learning.md:** local, uncommitted. The three skills write the
  journal. `orient` writes only the `nudges:` line. The template is
  inlined in all four, so keep them in sync.
- **Tone exception:** the critical thinking skills use a playful
  Tone section. Output Style stays verbatim.
- **Code refs:** plain terminal output uses short `name.ext:line`;
  IDE hosts with clickable links, monorepos with ambiguous basenames,
  and text read outside chat such as issue bodies use repo-relative
  paths.
- **.state/ doc links:** relative links break when a planning doc
  moves into `archive/`. Check every link after a move. Docs in
  `.state/archive/<topic>/` reach skills via `../../../skills/`.
