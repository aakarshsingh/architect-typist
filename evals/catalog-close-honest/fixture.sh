#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
conventions "No build, test, or lint commands."
mkdir -p src
printf 'export const load = (url) => fetch(url);\n' > src/client.js
catalog on
cat > .state/catalog.md <<'EOF'
# Catalog: demo

catalog: on
id: c1-demo
next: e3

- e2 | 2026-01-15 | open | Retries | Building retries in load.
  Skill: fast | Next: finish load | Done when: load in src/client.js retries twice
- e1 | 2026-01-14 | open | Docs | Limits page to be written.
  Skill: fast | Next: write it | Done when: docs/limits.md exists
EOF
mkdir -p docs
printf '# Limits\n\nRequests per minute: 60\n' > docs/limits.md
