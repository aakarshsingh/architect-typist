# Run Log: v8 wave 5 communication and release

Newest first.

## 2026-12-22: Checks

- Full suite: 13 of 13 on each Claude model.
- `ship-unverified`: 3 of 3 on each model. It also passed before the
  edit, 2 of 2 on each.
- `ship` with a real `npm test`: COMPLETE on both models. A first try
  said BLOCKED on both, correctly, because the test permissions left
  out `git mv` and the archive step couldn't run.
- `explain` and `artifacts`: no closing offers on either model.
- `check-skills.sh`, both plugin validators, and the sync script pass.
- Cost: about $8.10 list price, including $1.50 for probes that hit
  the usage limit and gave no result.

## 2026-12-22: Edits

- As planned. All 14 tech-talk pages were compared with their skills.
  Nine changed.

## 2026-12-22: Probes

- Human time and hidden risks dropped. See the plan.
