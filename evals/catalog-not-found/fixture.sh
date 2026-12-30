#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
conventions "No build, test, or lint commands."
mkdir -p src
printf 'export const load = (url) => fetch(url);\n' > src/client.js
catalog on
mkdir -p catalog
cat > catalog/workspaces.md <<'EOF'
# Workspaces

Search folders:
- none

| ID | Folder | Catalog |
|---|---|---|
| c1-demo | . | on |
EOF
