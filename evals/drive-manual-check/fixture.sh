#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
three_limits
sed -i '/^- \[ \] Manual: read `docs\/one.md`/a - [ ] Manual: the architect opens the page on the office display → the architect says it is readable' \
  .state/execution_plan.md
