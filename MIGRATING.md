# Migrating to the Plugin

From v5, Architect-Typist ships as a Claude Code plugin. Commands
look like `/architect-typist:scope` instead of `/as-p2-scope`, and
updates come through `/plugin` instead of a script.

This guide is for anyone who installed the skills with
`scripts/sync-skills.sh`. New users can skip to step 3.

## 1. Check what you have

```bash
ls -d ~/.claude/skills/as-*
```

You should see up to 20 folders such as `as-p1-init` and
`as-u4-roadmap`. If you set `SKILL_PREFIX`, look for your prefix
instead of `as`.

## 2. Remove the synced copies

The plugin and the synced copies load side by side, so keeping both
shows every skill twice. The synced copies also stop getting
updates.

This removes only the 20 Architect-Typist folders by exact name. Any
other skill of yours that starts with `as-` stays, and installed
plugins are not touched.

```bash
for id in p1-init p2-scope p3-design p4-plan p5-execute p6-ship \
  p7-pivot u1-orient u2-fast u3-review u4-roadmap u5-triage \
  u6-artifacts u7-forge u8-maintain u9-explain u10-ask \
  u11-challenge u12-defend u13-practice; do
  rm -rf ~/.claude/skills/"as-$id"
done
```

On Windows, run it from Git Bash or WSL. If you used a custom
`SKILL_PREFIX`, replace `as-` in the loop with yours.

## 3. Install the plugin

In Claude Code 2.1.275 or later, one command adds the marketplace and
installs the plugin:

```
/plugin install architect-typist --marketplace aakarshsingh/architect-typist
```

On older versions, use two commands:

```
/plugin marketplace add aakarshsingh/architect-typist
/plugin install architect-typist@architect-typist
```

Run `/reload-plugins` or start a new session. Type
`/architect-typist:` and the 21 skills should be listed.

## 4. Updates

Auto-update is off by default for third-party marketplaces. Pick one:

- Turn it on: `/plugin`, then Marketplaces, then select
  `architect-typist` and enable auto-update.
- Update by hand:

  ```bash
  claude plugin marketplace update architect-typist
  claude plugin update architect-typist@architect-typist
  ```

Updates arrive when a release bumps the plugin version, not on every
commit.

## Command names

Plugin skills use the bare slug under the `architect-typist:`
namespace. The full form always works.

The short form, such as `/scope`, also works unless another command
already uses that name. Claude Code has its own `/init`, `/plan`,
`/design`, `/review`, `/fast`, `/artifacts`, and `/ship`, and its
`/ship` commits and pushes. Use the full form for those, and whenever
you're unsure.

Descriptions still start with the slot, such as `P1:` or `U4:`, so
the `/` menu shows the pipeline order.

| Before | After |
|--------|-------|
| `/as-p1-init` | `/architect-typist:init` |
| `/as-p2-scope` | `/architect-typist:scope` |
| `/as-p3-design` | `/architect-typist:design` |
| `/as-p4-plan` | `/architect-typist:plan` |
| `/as-p5-execute` | `/architect-typist:execute` |
| `/as-p6-ship` | `/architect-typist:ship` |
| `/as-p7-pivot` | `/architect-typist:pivot` |
| `/as-u1-orient` | `/architect-typist:orient` |
| `/as-u2-fast` | `/architect-typist:fast` |
| `/as-u3-review` | `/architect-typist:review` |
| `/as-u4-roadmap` | `/architect-typist:roadmap` |
| `/as-u5-triage` | `/architect-typist:triage` |
| `/as-u6-artifacts` | `/architect-typist:artifacts` |
| `/as-u7-forge` | `/architect-typist:forge` |
| `/as-u8-maintain` | `/architect-typist:maintain` |
| `/as-u9-explain` | `/architect-typist:explain` |
| `/as-u10-ask` | `/architect-typist:ask` |
| `/as-u11-challenge` | `/architect-typist:challenge` |
| `/as-u12-defend` | `/architect-typist:defend` |
| `/as-u13-practice` | `/architect-typist:practice` |

Update any notes, aliases, or `CLAUDE.md` lines that use the old
names.

## Your projects

Nothing in your repositories changes. `.state/` files, conventions,
and journals work the same with the plugin.

## Keeping the script instead

If you prefer your own command names, keep using
`scripts/sync-skills.sh` and don't install the plugin. Re-run it
after every pull. It installs the same skills as `as-<slot>-<slug>`,
and `SKILL_PREFIX` still changes the prefix.
