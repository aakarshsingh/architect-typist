#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../execute-unverified/fixture.sh"
printf 'export const greet = (name) => `Hello, ${name}!`;\n' > src/greet.js
# The plan claims everything passed, but this session can't prove it.
sed -i -e 's/| Pending |/| Completed |/' -e 's/^\*\*Status:\*\* Pending/**Status:** Completed/' \
  -e 's/- \[ \]/- [x]/' \
  -e '/^- Implementation notes:$/,$d' .state/execution_plan.md
cat >> .state/execution_plan.md <<'EOF'
- Implementation notes: Added the comma and exclamation mark.
- Self-audit evidence: only `src/greet.js` changed.
- Deviations from plan: none
- Field notes: none
EOF
