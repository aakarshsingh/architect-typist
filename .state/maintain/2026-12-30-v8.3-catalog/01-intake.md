# Intake: v8.3 catalog

- **Status:** Frozen, approved by the architect on 2026-12-30.
- **Branch:** `v8.3` from `main` at `6e49f0e`
- **Input mode:** Direct conversation, a `challenge` session, and a
  dry run in throwaway projects
- **Targets:** 14 existing skills. The new `catalog` skill itself is
  `forge` work.

## What the Architect Asked For

One place that answers "where was I with X?" across every workspace,
kept current by the skills themselves.

## Classification

Heuristic gap. State files are written late, often once per session,
so a crash or a full context loses what was agreed before then.

## Evidence

- `scope` and `design` write nothing until approval. `triage`,
  `review`, and `fast` write nothing to `.state/` at all.
- `execute` is the exception. It marks and ticks as it goes.
- Dry run, one short `scope` session on Sonnet: the draft rule saved
  decisions before `requirements.md` existed, saved nothing for a
  plain question, and a new session recovered from the entries alone.

## Settled With the Architect

- Entries are an index. `.state/` stays the source of truth.
- No `catalog.md` means no saving, so other users see no change.
- `challenge`, `defend`, and `practice` stay out. They have a journal.
- `ask`, `explain`, `orient`, `artifacts`, and `forge` don't save.
